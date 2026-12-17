
MBAPIT_14_MAR_84_0002:
  00e6:0002  PUSH DS
  00e6:0003  MOV DS,word ptr CS:[0x0]
  00e6:0008  PUSH BP
  00e6:0009  MOV BP,SP
  00e6:000b  MOV AX,0x0
  00e6:000e  MOV DX,AX
  00e6:0010  LES BX,[BP + 0x16]
  00e6:0013  MOV word ptr ES:[BX],AX
  00e6:0016  MOV word ptr ES:[BX + 0x2],DX
  00e6:001a  MOV AX,word ptr [BP + 0x14]
  00e6:001d  OR AX,word ptr [BP + 0x12]
  00e6:0020  JNZ 0x00e6:0027
  00e6:0022  MOV AX,0xfdde
  00e6:0025  JMP 0x00e6:0058
  00e6:0027  CMP word ptr [BP + 0x10],0x0
  00e6:002b  JNZ 0x00e6:004a
  00e6:002d  LES BX,[BP + 0x16]
  00e6:0030  PUSH ES
  00e6:0031  PUSH BX
  00e6:0032  LES BX,[BP + 0x12]
  00e6:0035  PUSH ES
  00e6:0036  PUSH BX
  00e6:0037  LES BX,[BP + 0xc]
  00e6:003a  PUSH ES
  00e6:003b  PUSH BX
  00e6:003c  PUSH word ptr [BP + 0xa]
  00e6:003f  PUSH word ptr [BP + 0x8]
  00e6:0042  CALL 0x00e6:0bbb
  00e6:0045  MOV [0x0],AX
  00e6:0048  JMP 0x00e6:0058
  00e6:004a  CMP word ptr [BP + 0x10],0x1
  00e6:004e  JNZ 0x00e6:0055
  00e6:0050  MOV AX,0x104
  00e6:0053  JMP 0x00e6:0058
  00e6:0055  MOV AX,0x2
  00e6:0058  POP BP
  00e6:0059  POP DS
  00e6:005a  RETF 0x12

MBAPIT_14_MAR_84_005d:
  00e6:005d  PUSH DS
  00e6:005e  MOV DS,word ptr CS:[0x0]
  00e6:0063  PUSH BP
  00e6:0064  MOV BP,SP
  00e6:0066  MOV AX,word ptr [BP + 0xa]
  00e6:0069  OR AX,word ptr [BP + 0x8]
  00e6:006c  JNZ 0x00e6:0074
  00e6:006e  MOV AX,0x105
  00e6:0071  JMP 0x00e6:012e
  00e6:0074  LES BX,[BP + 0x8]
  00e6:0077  LES AX,ES:[BX + 0x28]
  00e6:007b  MOV [0xa],AX
  00e6:007e  MOV word ptr [0xc],ES
  00e6:0082  LES BX,[BP + 0x8]
  00e6:0085  LES BX,ES:[BX + 0x18]
  00e6:0089  MOV word ptr [0x2],BX
  00e6:008d  MOV word ptr [0x4],ES
  00e6:0091  LES AX,ES:[BX + 0x4]
  00e6:0095  MOV [0x6],AX
  00e6:0098  MOV word ptr [0x8],ES
  00e6:009c  LES BX,[0x2]
  00e6:00a0  LES BX,ES:[BX]
  00e6:00a3  PUSH ES
  00e6:00a4  PUSH BX
  00e6:00a5  MOV AL,0x0
  00e6:00a7  PUSH AX
  00e6:00a8  MOV AX,0x0
  00e6:00ab  MOV DX,AX
  00e6:00ad  PUSH DX
  00e6:00ae  PUSH AX
  00e6:00af  CALLF 0x01f5:0012
  00e6:00b4  MOV [0xe],AX
  00e6:00b7  CMP AX,-0x1
  00e6:00ba  JG 0x00e6:00c2
  00e6:00bc  MOV word ptr [0xe],0xfde7
  00e6:00c2  MOV AX,0xffff
  00e6:00c5  LES BX,[0xa]
  00e6:00c9  MOV word ptr ES:[BX],AX
  00e6:00cc  MOV word ptr ES:[BX + 0x2],AX
  00e6:00d0  MOV byte ptr ES:[BX + 0x8],0xff
  00e6:00d5  MOV AL,0x0
  00e6:00d7  MOV byte ptr ES:[BX + 0xe],AL
  00e6:00db  LES BX,[0x6]
  00e6:00df  MOV byte ptr ES:[BX + 0x8],AL
  00e6:00e3  LES BX,[0x2]
  00e6:00e7  LES BX,ES:[BX]
  00e6:00ea  PUSH ES
  00e6:00eb  PUSH BX
  00e6:00ec  CALLF 0x01f5:0009
  00e6:00f1  MOV [0x10],AX
  00e6:00f4  MOV CX,0x0
  00e6:00f7  MOV DX,CX
  00e6:00f9  LES BX,[0x2]
  00e6:00fd  MOV word ptr ES:[BX],CX
  00e6:0100  MOV word ptr ES:[BX + 0x2],DX
  00e6:0104  CMP word ptr [0xe],0x2
  00e6:0109  JL 0x00e6:0116
  00e6:010b  CMP AX,-0x1
  00e6:010e  JG 0x00e6:0116
  00e6:0110  MOV word ptr [0xe],0xfdf4
  00e6:0116  LES BX,[BP + 0x8]
  00e6:0119  PUSH ES
  00e6:011a  PUSH BX
  00e6:011b  CALL 0x00e6:09b3
  00e6:011e  MOV [0x10],AX
  00e6:0121  CMP word ptr [0xe],0x2
  00e6:0126  JL 0x00e6:012b
  00e6:0128  MOV [0xe],AX
  00e6:012b  MOV AX,[0xe]
  00e6:012e  POP BP
  00e6:012f  POP DS
  00e6:0130  RETF 0x4

FUN_00e6_0133:
  00e6:0133  PUSH BP
  00e6:0134  MOV BP,SP
  00e6:0136  LES BX,[BP + 0xa]
  00e6:0139  CMP byte ptr ES:[BX + 0x10],0xff
  00e6:013e  JNZ 0x00e6:0145
  00e6:0140  MOV AX,0xfdf7
  00e6:0143  JMP 0x00e6:0199
  00e6:0145  CMP word ptr [BP + 0x4],0x0
  00e6:0149  JZ 0x00e6:0196
  00e6:014b  MOV AX,word ptr [BP + 0x4]
  00e6:014e  MOV [0x12],AX
  00e6:0151  LES BX,[BP + 0xa]
  00e6:0154  LES BX,ES:[BX]
  00e6:0157  PUSH ES
  00e6:0158  PUSH BX
  00e6:0159  LES BX,[BP + 0xa]
  00e6:015c  PUSH word ptr ES:[BX + 0xa]
  00e6:0160  PUSH word ptr ES:[BX + 0x8]
  00e6:0164  LEA AX,[BX + 0xc]
  00e6:0167  PUSH ES
  00e6:0168  PUSH AX
  00e6:0169  LES BX,[BP + 0x6]
  00e6:016c  PUSH ES
  00e6:016d  PUSH BX
  00e6:016e  MOV AX,0x12
  00e6:0171  PUSH DS
  00e6:0172  PUSH AX
  00e6:0173  LES BX,[BP + 0xa]
  00e6:0176  LEA AX,[BX + 0x10]
  00e6:0179  PUSH ES
  00e6:017a  PUSH AX
  00e6:017b  CALLF 0x01f3:003f
  00e6:0180  MOV [0x14],AX
  00e6:0183  CMP AX,-0x1
  00e6:0186  JLE 0x00e6:0191
  00e6:0188  MOV AX,word ptr [BP + 0x4]
  00e6:018b  CMP AX,word ptr [0x12]
  00e6:018f  JZ 0x00e6:0196
  00e6:0191  MOV AX,0xfdf9
  00e6:0194  JMP 0x00e6:0199
  00e6:0196  MOV AX,0x2
  00e6:0199  POP BP
  00e6:019a  RET 0xa

FUN_00e6_019d:
  00e6:019d  PUSH BP
  00e6:019e  MOV BP,SP
  00e6:01a0  MOV AX,0x16
  00e6:01a3  PUSH DS
  00e6:01a4  PUSH AX
  00e6:01a5  MOV AX,0x0
  00e6:01a8  PUSH AX
  00e6:01a9  MOV AX,0xa
  00e6:01ac  PUSH AX
  00e6:01ad  MOV AX,0x0
  00e6:01b0  PUSH AX
  00e6:01b1  CALLF 0x01fa:0087
  00e6:01b6  MOV [0x5e],AX
  00e6:01b9  CMP AX,-0x1
  00e6:01bc  JG 0x00e6:01c3
  00e6:01be  MOV AX,0xfdfe
  00e6:01c1  JMP 0x00e6:020f
  00e6:01c3  LES BX,[BP + 0x4]
  00e6:01c6  PUSH ES
  00e6:01c7  PUSH BX
  00e6:01c8  LES BX,[0x16]
  00e6:01cc  PUSH ES
  00e6:01cd  PUSH BX
  00e6:01ce  MOV AX,0xa
  00e6:01d1  PUSH AX
  00e6:01d2  CALL 0x00e6:0133
  00e6:01d5  MOV [0x5e],AX
  00e6:01d8  CMP AX,-0x1
  00e6:01db  JG 0x00e6:01ed
  00e6:01dd  LES BX,[0x16]
  00e6:01e1  PUSH ES
  00e6:01e2  PUSH BX
  00e6:01e3  CALLF 0x01fa:0090
  00e6:01e8  MOV [0x60],AX
  00e6:01eb  JMP 0x00e6:0251
  00e6:01ed  LES BX,[0x16]
  00e6:01f1  CMP word ptr ES:[BX],0x1
  00e6:01f5  JA 0x00e6:01fe
  00e6:01f7  CMP word ptr ES:[BX + 0x2],0x0
  00e6:01fc  JZ 0x00e6:0211
  00e6:01fe  LES BX,[0x16]
  00e6:0202  PUSH ES
  00e6:0203  PUSH BX
  00e6:0204  CALLF 0x01fa:0090
  00e6:0209  MOV [0x60],AX
  00e6:020c  MOV AX,0xfdf8
  00e6:020f  JMP 0x00e6:0287
  00e6:0211  LES BX,[0x16]
  00e6:0215  PUSH ES
  00e6:0216  PUSH BX
  00e6:0217  CALLF 0x01fa:0090
  00e6:021c  MOV [0x5e],AX
  00e6:021f  CMP AX,-0x1
  00e6:0222  JG 0x00e6:0229
  00e6:0224  MOV AX,0xfdfa
  00e6:0227  JMP 0x00e6:0287
  00e6:0229  LES BX,[BP + 0x4]
  00e6:022c  CMP byte ptr ES:[BX + 0x10],0xff
  00e6:0231  JNZ 0x00e6:0238
  00e6:0233  MOV AX,0xfdf7
  00e6:0236  JMP 0x00e6:0287
  00e6:0238  LES BX,[BP + 0x4]
  00e6:023b  PUSH ES
  00e6:023c  PUSH BX
  00e6:023d  MOV AX,0x1a
  00e6:0240  PUSH DS
  00e6:0241  PUSH AX
  00e6:0242  MOV AX,0x42
  00e6:0245  PUSH AX
  00e6:0246  CALL 0x00e6:0133
  00e6:0249  MOV [0x5e],AX
  00e6:024c  CMP AX,-0x1
  00e6:024f  JG 0x00e6:0256
  00e6:0251  MOV AX,0xfdf9
  00e6:0254  JMP 0x00e6:0287
  00e6:0256  MOV AX,[0x1a]
  00e6:0259  MOV DX,word ptr [0x1c]
  00e6:025d  LES BX,[BP + 0x8]
  00e6:0260  MOV word ptr ES:[BX],AX
  00e6:0263  MOV word ptr ES:[BX + 0x2],DX
  00e6:0267  MOV AX,[0x1e]
  00e6:026a  MOV word ptr ES:[BX + 0x4],AX
  00e6:026e  MOV AX,[0x24]
  00e6:0271  MOV DX,word ptr [0x26]
  00e6:0275  MOV word ptr ES:[BX + 0xa],AX
  00e6:0279  MOV word ptr ES:[BX + 0xc],DX
  00e6:027d  MOV AX,[0x28]
  00e6:0280  MOV word ptr ES:[BX + 0xe],AX
  00e6:0284  MOV AX,0x2
  00e6:0287  POP BP
  00e6:0288  RET 0x8

FUN_00e6_028b:
  00e6:028b  PUSH BP
  00e6:028c  MOV BP,SP
  00e6:028e  MOV word ptr [0x66],0x0
  00e6:0294  MOV AX,[0x66]
  00e6:0297  CMP word ptr [BP + 0x8],AX
  00e6:029a  JBE 0x00e6:02da
  00e6:029c  MOV CX,0x12
  00e6:029f  MUL CX
  00e6:02a1  LES BX,[BP + 0xa]
  00e6:02a4  MOV DX,word ptr ES:[BX + 0xc]
  00e6:02a8  MOV DI,word ptr ES:[BX + 0xe]
  00e6:02ac  MOV SI,AX
  00e6:02ae  LES BX,[BP + 0x4]
  00e6:02b1  MOV word ptr ES:[BX + SI + 0xe],DX
  00e6:02b5  MOV word ptr ES:[BX + SI + 0x10],DI
  00e6:02b9  LES BX,[BP + 0xa]
  00e6:02bc  PUSH ES
  00e6:02bd  PUSH BX
  00e6:02be  LES BX,[BP + 0x4]
  00e6:02c1  LEA AX,[BX + SI]
  00e6:02c3  PUSH ES
  00e6:02c4  PUSH AX
  00e6:02c5  MOV AX,0xc
  00e6:02c8  PUSH AX
  00e6:02c9  CALL 0x00e6:0133
  00e6:02cc  MOV [0x68],AX
  00e6:02cf  CMP AX,-0x1
  00e6:02d2  JLE 0x00e6:02dd
  00e6:02d4  INC word ptr [0x66]
  00e6:02d8  JMP 0x00e6:0294
  00e6:02da  MOV AX,0x2
  00e6:02dd  POP BP
  00e6:02de  RET 0xa

FUN_00e6_02e1:
  00e6:02e1  PUSH BP
  00e6:02e2  MOV BP,SP
  00e6:02e4  MOV word ptr [0x6a],0x0
  00e6:02ea  MOV AX,[0x6a]
  00e6:02ed  CMP word ptr [BP + 0x8],AX
  00e6:02f0  JBE 0x00e6:034d
  00e6:02f2  MOV CX,0x12
  00e6:02f5  MUL CX
  00e6:02f7  MOV SI,AX
  00e6:02f9  LES BX,[BP + 0x4]
  00e6:02fc  LEA DX,[BX + SI + 0x8]
  00e6:02ff  PUSH ES
  00e6:0300  PUSH DX
  00e6:0301  LES BX,[BP + 0x4]
  00e6:0304  MOV AX,word ptr ES:[BX + SI]
  00e6:0307  MOV DX,0x0
  00e6:030a  PUSH DX
  00e6:030b  PUSH AX
  00e6:030c  MOV AX,0x0
  00e6:030f  PUSH AX
  00e6:0310  CALLF 0x01fa:0087
  00e6:0315  MOV [0x6c],AX
  00e6:0318  CMP AX,-0x1
  00e6:031b  JLE 0x00e6:0350
  00e6:031d  LES BX,[BP + 0xa]
  00e6:0320  PUSH ES
  00e6:0321  PUSH BX
  00e6:0322  MOV AX,[0x6a]
  00e6:0325  MOV CX,0x12
  00e6:0328  MUL CX
  00e6:032a  MOV SI,AX
  00e6:032c  LES BX,[BP + 0x4]
  00e6:032f  LES BX,ES:[BX + SI + 0x8]
  00e6:0333  PUSH ES
  00e6:0334  PUSH BX
  00e6:0335  LES BX,[BP + 0x4]
  00e6:0338  PUSH word ptr ES:[BX + SI + 0x2]
  00e6:033c  CALL 0x00e6:0133
  00e6:033f  MOV [0x6c],AX
  00e6:0342  CMP AX,-0x1
  00e6:0345  JLE 0x00e6:0350
  00e6:0347  INC word ptr [0x6a]
  00e6:034b  JMP 0x00e6:02ea
  00e6:034d  MOV AX,0x2
  00e6:0350  POP BP
  00e6:0351  RET 0xa

FUN_00e6_0354:
  00e6:0354  PUSH BP
  00e6:0355  MOV BP,SP
  00e6:0357  MOV word ptr [0x6e],0x0
  00e6:035d  MOV AX,[0x6e]
  00e6:0360  CMP word ptr [BP + 0x8],AX
  00e6:0363  JBE 0x00e6:03a9
  00e6:0365  MOV CX,0x12
  00e6:0368  MUL CX
  00e6:036a  MOV SI,AX
  00e6:036c  MOV AX,0x0
  00e6:036f  MOV DX,AX
  00e6:0371  LES BX,[BP + 0x4]
  00e6:0374  MOV word ptr ES:[BX + SI + 0x8],AX
  00e6:0378  MOV word ptr ES:[BX + SI + 0xa],DX
  00e6:037c  PUSH ES
  00e6:037d  LES DI,[BP + 0xa]
  00e6:0380  MOV AX,word ptr ES:[DI + 0xc]
  00e6:0384  MOV DX,word ptr ES:[DI + 0xe]
  00e6:0388  POP ES
  00e6:0389  MOV word ptr ES:[BX + SI + 0xe],AX
  00e6:038d  MOV word ptr ES:[BX + SI + 0x10],DX
  00e6:0391  MOV AX,word ptr ES:[BX + SI + 0x2]
  00e6:0395  MOV DX,0x0
  00e6:0398  LES BX,[BP + 0xa]
  00e6:039b  ADD word ptr ES:[BX + 0xc],AX
  00e6:039f  ADC word ptr ES:[BX + 0xe],DX
  00e6:03a3  INC word ptr [0x6e]
  00e6:03a7  JMP 0x00e6:035d
  00e6:03a9  MOV AX,0x2
  00e6:03ac  POP BP
  00e6:03ad  RET 0xa

FUN_00e6_03b0:
  00e6:03b0  PUSH BP
  00e6:03b1  MOV BP,SP
  00e6:03b3  MOV AX,0x72
  00e6:03b6  PUSH DS
  00e6:03b7  PUSH AX
  00e6:03b8  MOV AX,0x0
  00e6:03bb  PUSH AX
  00e6:03bc  MOV AX,0x10
  00e6:03bf  PUSH AX
  00e6:03c0  MOV AX,0x0
  00e6:03c3  PUSH AX
  00e6:03c4  CALLF 0x01fa:0087
  00e6:03c9  CMP AX,-0x1
  00e6:03cc  JLE 0x00e6:042e
  00e6:03ce  MOV AL,0x0
  00e6:03d0  LES DI,[0x72]
  00e6:03d4  MOV CX,0x10
  00e6:03d7  CLD
  00e6:03d8  STOSB.REP ES:DI
  00e6:03da  LES AX,[0x72]
  00e6:03de  PUSH ES
  00e6:03df  LES BX,[BP + 0x4]
  00e6:03e2  MOV word ptr ES:[BX],AX
  00e6:03e5  POP DX
  00e6:03e6  MOV word ptr ES:[BX + 0x2],DX
  00e6:03ea  MOV BX,AX
  00e6:03ec  MOV AX,0x10
  00e6:03ef  MOV DX,ES
  00e6:03f1  MOV word ptr ES:[BX + 0x4],AX
  00e6:03f5  MOV SI,BX
  00e6:03f7  MOV word ptr ES:[SI + 0x6],0xffff
  00e6:03fd  MOV DI,BX
  00e6:03ff  MOV word ptr ES:[DI + 0x8],AX
  00e6:0403  MOV CX,0x0
  00e6:0406  MOV word ptr ES:[BX + 0xc],CX
  00e6:040a  MOV AX,0x7
  00e6:040d  MOV word ptr ES:[BX + 0xe],AX
  00e6:0411  MOV CX,0x10
  00e6:0414  MUL CX
  00e6:0416  MOV [0x7a],AX
  00e6:0419  PUSH ES
  00e6:041a  PUSH BX
  00e6:041b  MOV DX,0x0
  00e6:041e  PUSH DX
  00e6:041f  PUSH AX
  00e6:0420  MOV AX,0x0
  00e6:0423  PUSH AX
  00e6:0424  CALLF 0x01fa:0087
  00e6:0429  CMP AX,-0x1
  00e6:042c  JG 0x00e6:0433
  00e6:042e  MOV AX,0xfdfe
  00e6:0431  JMP 0x00e6:0450
  00e6:0433  LES BX,[0x72]
  00e6:0437  LES DI,ES:[BX]
  00e6:043a  MOV AL,0x0
  00e6:043c  MOV CX,word ptr [0x7a]
  00e6:0440  CLD
  00e6:0441  STOSB.REP ES:DI
  00e6:0443  LES BX,[0x72]
  00e6:0447  MOV word ptr ES:[BX + 0xa],0x10
  00e6:044d  MOV AX,0x2
  00e6:0450  POP BP
  00e6:0451  RET 0x4

FUN_00e6_0454:
  00e6:0454  PUSH BP
  00e6:0455  MOV BP,SP
  00e6:0457  MOV AX,0x7d
  00e6:045a  MOV [0x86],AX
  00e6:045d  MOV CX,0x7e
  00e6:0460  PUSH DS
  00e6:0461  PUSH CX
  00e6:0462  MOV DX,0x0
  00e6:0465  PUSH DX
  00e6:0466  PUSH AX
  00e6:0467  MOV AX,0x0
  00e6:046a  PUSH AX
  00e6:046b  CALLF 0x01fa:0087
  00e6:0470  MOV [0x8c],AX
  00e6:0473  CMP AX,-0x1
  00e6:0476  JG 0x00e6:047e
  00e6:0478  MOV AX,0xfdf6
  00e6:047b  JMP 0x00e6:0537
  00e6:047e  MOV AL,0x0
  00e6:0480  LES DI,[0x7e]
  00e6:0484  MOV CX,word ptr [0x86]
  00e6:0488  CLD
  00e6:0489  STOSB.REP ES:DI
  00e6:048b  LES AX,[0x7e]
  00e6:048f  PUSH ES
  00e6:0490  LES BX,[BP + 0x4]
  00e6:0493  MOV word ptr ES:[BX],AX
  00e6:0496  POP DX
  00e6:0497  MOV word ptr ES:[BX + 0x2],DX
  00e6:049b  PUSH DX
  00e6:049c  PUSH AX
  00e6:049d  MOV AX,0x42
  00e6:04a0  PUSH AX
  00e6:04a1  CALLF 0x01e2:0002
  00e6:04a6  PUSH ES
  00e6:04a7  LES SI,[0x7e]
  00e6:04ab  MOV word ptr ES:[SI + 0x28],BX
  00e6:04af  POP DX
  00e6:04b0  MOV word ptr ES:[SI + 0x2a],DX
  00e6:04b4  PUSH DX
  00e6:04b5  PUSH BX
  00e6:04b6  MOV AX,0x10
  00e6:04b9  PUSH AX
  00e6:04ba  CALLF 0x01e2:0002
  00e6:04bf  PUSH ES
  00e6:04c0  LES SI,[0x7e]
  00e6:04c4  MOV word ptr ES:[SI + 0x2c],BX
  00e6:04c8  POP DX
  00e6:04c9  MOV word ptr ES:[SI + 0x2e],DX
  00e6:04cd  PUSH DX
  00e6:04ce  PUSH BX
  00e6:04cf  MOV AX,0x7
  00e6:04d2  PUSH AX
  00e6:04d3  CALLF 0x01e2:0002
  00e6:04d8  PUSH ES
  00e6:04d9  LES SI,[0x7e]
  00e6:04dd  MOV word ptr ES:[SI + 0x18],BX
  00e6:04e1  POP DX
  00e6:04e2  MOV word ptr ES:[SI + 0x1a],DX
  00e6:04e6  MOV word ptr [0x82],BX
  00e6:04ea  MOV word ptr [0x84],DX
  00e6:04ee  PUSH DX
  00e6:04ef  PUSH BX
  00e6:04f0  MOV AX,0x19
  00e6:04f3  PUSH AX
  00e6:04f4  CALLF 0x01e2:0002
  00e6:04f9  PUSH ES
  00e6:04fa  LES SI,[0x82]
  00e6:04fe  MOV word ptr ES:[SI + 0x4],BX
  00e6:0502  POP DX
  00e6:0503  MOV word ptr ES:[SI + 0x6],DX
  00e6:0507  LES BX,[0x7e]
  00e6:050b  LEA AX,[BX + 0x20]
  00e6:050e  PUSH ES
  00e6:050f  PUSH AX
  00e6:0510  CALL 0x00e6:03b0
  00e6:0513  MOV [0x8c],AX
  00e6:0516  CMP AX,-0x1
  00e6:0519  JLE 0x00e6:052f
  00e6:051b  LES BX,[0x7e]
  00e6:051f  LEA AX,[BX + 0x24]
  00e6:0522  PUSH ES
  00e6:0523  PUSH AX
  00e6:0524  CALL 0x00e6:03b0
  00e6:0527  MOV [0x8c],AX
  00e6:052a  CMP AX,-0x1
  00e6:052d  JG 0x00e6:0534
  00e6:052f  MOV AX,0xfdfe
  00e6:0532  JMP 0x00e6:0537
  00e6:0534  MOV AX,0x2
  00e6:0537  POP BP
  00e6:0538  RET 0x4

FUN_00e6_053b:
  00e6:053b  PUSH BP
  00e6:053c  MOV BP,SP
  00e6:053e  LES BX,[BP + 0x4]
  00e6:0541  LES AX,ES:[BX + 0x2c]
  00e6:0545  MOV [0x9a],AX
  00e6:0548  MOV word ptr [0x9c],ES
  00e6:054c  LES BX,[BP + 0x4]
  00e6:054f  LES AX,ES:[BX + 0x28]
  00e6:0553  MOV [0x96],AX
  00e6:0556  MOV word ptr [0x98],ES
  00e6:055a  LES BX,[BP + 0x4]
  00e6:055d  LES BX,ES:[BX + 0x18]
  00e6:0561  MOV word ptr [0x8e],BX
  00e6:0565  MOV word ptr [0x90],ES
  00e6:0569  MOV AL,0xff
  00e6:056b  LES SI,[0x9a]
  00e6:056f  MOV byte ptr ES:[SI],AL
  00e6:0572  MOV byte ptr ES:[SI + 0x1],AL
  00e6:0576  MOV byte ptr ES:[SI + 0x5],AL
  00e6:057a  MOV CX,0x0
  00e6:057d  LES BX,[0x96]
  00e6:0581  MOV word ptr ES:[BX + 0xa],CX
  00e6:0585  MOV byte ptr ES:[BX + 0xc],CL
  00e6:0589  MOV DX,0xffff
  00e6:058c  MOV word ptr ES:[BX + 0x4],DX
  00e6:0590  MOV word ptr ES:[BX + 0x6],DX
  00e6:0594  MOV word ptr ES:[BX],DX
  00e6:0597  MOV word ptr ES:[BX + 0x2],DX
  00e6:059b  MOV byte ptr ES:[BX + 0x9],AL
  00e6:059f  MOV byte ptr ES:[BX + 0x8],AL
  00e6:05a3  MOV DL,0x1
  00e6:05a5  LES BX,[0x8e]
  00e6:05a9  MOV byte ptr ES:[BX + 0x8],DL
  00e6:05ad  MOV byte ptr ES:[BX + 0xf],DL
  00e6:05b1  MOV byte ptr ES:[BX + 0x18],CL
  00e6:05b5  LES BX,ES:[BX + 0x4]
  00e6:05b9  MOV word ptr [0x92],BX
  00e6:05bd  MOV word ptr [0x94],ES
  00e6:05c1  MOV byte ptr ES:[BX],CL
  00e6:05c4  MOV byte ptr ES:[BX + 0x1],AL
  00e6:05c8  MOV byte ptr ES:[BX + 0x2],CL
  00e6:05cc  MOV AX,0x0
  00e6:05cf  MOV DX,AX
  00e6:05d1  MOV word ptr ES:[BX + 0x3],AX
  00e6:05d5  MOV word ptr ES:[BX + 0x5],DX
  00e6:05d9  MOV byte ptr ES:[BX + 0x7],CL
  00e6:05dd  MOV byte ptr ES:[BX + 0x8],CL
  00e6:05e1  MOV byte ptr ES:[BX + 0x9],0x8
  00e6:05e6  MOV byte ptr ES:[BX + 0xa],CL
  00e6:05ea  MOV AX,0x2
  00e6:05ed  POP BP
  00e6:05ee  RET 0x4

FUN_00e6_05f1:
  00e6:05f1  PUSH BP
  00e6:05f2  MOV BP,SP
  00e6:05f4  LES BX,[BP + 0x4]
  00e6:05f7  PUSH ES
  00e6:05f8  PUSH BX
  00e6:05f9  CALL 0x00e6:0454
  00e6:05fc  MOV [0xa0],AX
  00e6:05ff  CMP AX,-0x1
  00e6:0602  JLE 0x00e6:061a
  00e6:0604  LES BX,[BP + 0x4]
  00e6:0607  LES BX,ES:[BX]
  00e6:060a  PUSH ES
  00e6:060b  PUSH BX
  00e6:060c  CALL 0x00e6:053b
  00e6:060f  MOV [0xa0],AX
  00e6:0612  CMP AX,-0x1
  00e6:0615  JLE 0x00e6:061a
  00e6:0617  MOV AX,0x2
  00e6:061a  POP BP
  00e6:061b  RET 0x4

FUN_00e6_061e:
  00e6:061e  PUSH BP
  00e6:061f  MOV BP,SP
  00e6:0621  LES BX,[BP + 0x8]
  00e6:0624  MOV AX,word ptr ES:[BX + 0x4]
  00e6:0628  MOV CX,0x12
  00e6:062b  MUL CX
  00e6:062d  MOV [0xa6],AX
  00e6:0630  MOV CX,0xa2
  00e6:0633  PUSH DS
  00e6:0634  PUSH CX
  00e6:0635  MOV DX,0x0
  00e6:0638  PUSH DX
  00e6:0639  PUSH AX
  00e6:063a  MOV AX,0x0
  00e6:063d  PUSH AX
  00e6:063e  CALLF 0x01fa:0087
  00e6:0643  MOV [0xb0],AX
  00e6:0646  CMP AX,-0x1
  00e6:0649  JG 0x00e6:064e
  00e6:064b  JMP 0x00e6:06dc
  00e6:064e  MOV AL,0x0
  00e6:0650  LES DI,[0xa2]
  00e6:0654  MOV CX,word ptr [0xa6]
  00e6:0658  CLD
  00e6:0659  STOSB.REP ES:DI
  00e6:065b  LES BX,[BP + 0x4]
  00e6:065e  PUSH ES
  00e6:065f  PUSH BX
  00e6:0660  LES BX,[BP + 0x8]
  00e6:0663  PUSH word ptr ES:[BX + 0x4]
  00e6:0667  LES BX,[0xa2]
  00e6:066b  PUSH ES
  00e6:066c  PUSH BX
  00e6:066d  CALL 0x00e6:028b
  00e6:0670  MOV [0xb0],AX
  00e6:0673  CMP AX,-0x1
  00e6:0676  JG 0x00e6:067b
  00e6:0678  JMP 0x00e6:070b
  00e6:067b  LES AX,[0xa2]
  00e6:067f  PUSH ES
  00e6:0680  LES BX,[BP + 0x8]
  00e6:0683  MOV word ptr ES:[BX + 0x6],AX
  00e6:0687  POP DX
  00e6:0688  MOV word ptr ES:[BX + 0x8],DX
  00e6:068c  MOV CX,0x0
  00e6:068f  MOV DI,CX
  00e6:0691  MOV word ptr [0xa2],CX
  00e6:0695  MOV word ptr [0xa4],DI
  00e6:0699  LES BX,[BP + 0x4]
  00e6:069c  PUSH ES
  00e6:069d  PUSH BX
  00e6:069e  LES BX,[BP + 0x8]
  00e6:06a1  PUSH word ptr ES:[BX + 0x4]
  00e6:06a5  PUSH DX
  00e6:06a6  PUSH AX
  00e6:06a7  CALL 0x00e6:02e1
  00e6:06aa  MOV [0xb0],AX
  00e6:06ad  CMP AX,-0x1
  00e6:06b0  JLE 0x00e6:06df
  00e6:06b2  LES BX,[BP + 0x8]
  00e6:06b5  MOV AX,word ptr ES:[BX + 0xe]
  00e6:06b9  MOV CX,0x12
  00e6:06bc  MUL CX
  00e6:06be  MOV [0xa6],AX
  00e6:06c1  MOV CX,0xa2
  00e6:06c4  PUSH DS
  00e6:06c5  PUSH CX
  00e6:06c6  MOV DX,0x0
  00e6:06c9  PUSH DX
  00e6:06ca  PUSH AX
  00e6:06cb  MOV AX,0x0
  00e6:06ce  PUSH AX
  00e6:06cf  CALLF 0x01fa:0087
  00e6:06d4  MOV [0xb0],AX
  00e6:06d7  CMP AX,-0x1
  00e6:06da  JG 0x00e6:06e1
  00e6:06dc  MOV AX,0xfdf6
  00e6:06df  JMP 0x00e6:0758
  00e6:06e1  MOV AL,0x0
  00e6:06e3  LES DI,[0xa2]
  00e6:06e7  MOV CX,word ptr [0xa6]
  00e6:06eb  CLD
  00e6:06ec  STOSB.REP ES:DI
  00e6:06ee  LES BX,[BP + 0x4]
  00e6:06f1  PUSH ES
  00e6:06f2  PUSH BX
  00e6:06f3  LES BX,[BP + 0x8]
  00e6:06f6  PUSH word ptr ES:[BX + 0xe]
  00e6:06fa  LES BX,[0xa2]
  00e6:06fe  PUSH ES
  00e6:06ff  PUSH BX
  00e6:0700  CALL 0x00e6:028b
  00e6:0703  MOV [0xb0],AX
  00e6:0706  CMP AX,-0x1
  00e6:0709  JG 0x00e6:071e
  00e6:070b  LES BX,[0xa2]
  00e6:070f  PUSH ES
  00e6:0710  PUSH BX
  00e6:0711  CALLF 0x01fa:0090
  00e6:0716  MOV [0xb2],AX
  00e6:0719  MOV AX,0xfdf9
  00e6:071c  JMP 0x00e6:0758
  00e6:071e  LES AX,[0xa2]
  00e6:0722  PUSH ES
  00e6:0723  LES BX,[BP + 0x8]
  00e6:0726  MOV word ptr ES:[BX + 0x10],AX
  00e6:072a  POP DX
  00e6:072b  MOV word ptr ES:[BX + 0x12],DX
  00e6:072f  MOV CX,0x0
  00e6:0732  MOV DI,CX
  00e6:0734  MOV word ptr [0xa2],CX
  00e6:0738  MOV word ptr [0xa4],DI
  00e6:073c  LES BX,[BP + 0x4]
  00e6:073f  PUSH ES
  00e6:0740  PUSH BX
  00e6:0741  LES BX,[BP + 0x8]
  00e6:0744  PUSH word ptr ES:[BX + 0xe]
  00e6:0748  PUSH DX
  00e6:0749  PUSH AX
  00e6:074a  CALL 0x00e6:0354
  00e6:074d  MOV [0xb0],AX
  00e6:0750  CMP AX,-0x1
  00e6:0753  JLE 0x00e6:0758
  00e6:0755  MOV AX,0x2
  00e6:0758  POP BP
  00e6:0759  RET 0x8

FUN_00e6_075c:
  00e6:075c  PUSH BP
  00e6:075d  MOV BP,SP
  00e6:075f  LES BX,[BP + 0x4]
  00e6:0762  MOV AX,word ptr ES:[BX + 0x8]
  00e6:0766  MOV DX,word ptr ES:[BX + 0xa]
  00e6:076a  OR DX,AX
  00e6:076c  JZ 0x00e6:0788
  00e6:076e  LES BX,ES:[BX]
  00e6:0771  PUSH ES
  00e6:0772  PUSH BX
  00e6:0773  LES BX,[BP + 0x4]
  00e6:0776  PUSH word ptr ES:[BX + 0xa]
  00e6:077a  PUSH word ptr ES:[BX + 0x8]
  00e6:077e  CALLF 0x01f3:002d
  00e6:0783  MOV [0xb4],AX
  00e6:0786  JMP 0x00e6:078e
  00e6:0788  MOV word ptr [0xb4],0x2
  00e6:078e  LES BX,[BP + 0x4]
  00e6:0791  LES BX,ES:[BX]
  00e6:0794  PUSH ES
  00e6:0795  PUSH BX
  00e6:0796  CALLF 0x01f3:0009
  00e6:079b  MOV [0xb6],AX
  00e6:079e  MOV AL,0x0
  00e6:07a0  LES DI,[BP + 0x4]
  00e6:07a3  MOV CX,0x11
  00e6:07a6  CLD
  00e6:07a7  STOSB.REP ES:DI
  00e6:07a9  CMP word ptr [0xb4],-0x1
  00e6:07ae  JG 0x00e6:07b5
  00e6:07b0  MOV AX,0xfdf9
  00e6:07b3  JMP 0x00e6:07c4
  00e6:07b5  CMP word ptr [0xb6],-0x1
  00e6:07ba  JG 0x00e6:07c1
  00e6:07bc  MOV AX,0xfdfb
  00e6:07bf  JMP 0x00e6:07c4
  00e6:07c1  MOV AX,0x2
  00e6:07c4  POP BP
  00e6:07c5  RET 0x4

FUN_00e6_07c8:
  00e6:07c8  PUSH BP
  00e6:07c9  MOV BP,SP
  00e6:07cb  LES BX,[BP + 0x4]
  00e6:07ce  LES BX,ES:[BX]
  00e6:07d1  PUSH ES
  00e6:07d2  PUSH BX
  00e6:07d3  LES BX,[BP + 0x4]
  00e6:07d6  LES BX,ES:[BX + 0x4]
  00e6:07da  PUSH ES
  00e6:07db  PUSH BX
  00e6:07dc  MOV AX,0x0
  00e6:07df  PUSH AX
  00e6:07e0  LES BX,[BP + 0x4]
  00e6:07e3  LEA AX,[BX + 0x8]
  00e6:07e6  PUSH ES
  00e6:07e7  PUSH AX
  00e6:07e8  CALLF 0x01f3:00bd
  00e6:07ed  MOV [0xb8],AX
  00e6:07f0  CMP AX,-0x1
  00e6:07f3  JG 0x00e6:0805
  00e6:07f5  LES BX,[BP + 0x4]
  00e6:07f8  PUSH ES
  00e6:07f9  PUSH BX
  00e6:07fa  CALL 0x00e6:075c
  00e6:07fd  MOV [0xba],AX
  00e6:0800  MOV AX,0xfdf9
  00e6:0803  JMP 0x00e6:0850
  00e6:0805  LES BX,[BP + 0x4]
  00e6:0808  MOV AX,0x0
  00e6:080b  MOV word ptr ES:[BX + 0xc],AX
  00e6:080f  MOV word ptr ES:[BX + 0xe],AX
  00e6:0813  LES BX,[BP + 0x8]
  00e6:0816  PUSH ES
  00e6:0817  PUSH BX
  00e6:0818  LES BX,[BP + 0x4]
  00e6:081b  PUSH ES
  00e6:081c  PUSH BX
  00e6:081d  CALL 0x00e6:019d
  00e6:0820  MOV [0xb8],AX
  00e6:0823  CMP AX,-0x1
  00e6:0826  JLE 0x00e6:083d
  00e6:0828  LES BX,[BP + 0x8]
  00e6:082b  PUSH ES
  00e6:082c  PUSH BX
  00e6:082d  LES BX,[BP + 0x4]
  00e6:0830  PUSH ES
  00e6:0831  PUSH BX
  00e6:0832  CALL 0x00e6:061e
  00e6:0835  MOV [0xb8],AX
  00e6:0838  CMP AX,-0x1
  00e6:083b  JG 0x00e6:084d
  00e6:083d  LES BX,[BP + 0x4]
  00e6:0840  PUSH ES
  00e6:0841  PUSH BX
  00e6:0842  CALL 0x00e6:075c
  00e6:0845  MOV [0xba],AX
  00e6:0848  MOV AX,[0xb8]
  00e6:084b  JMP 0x00e6:0850
  00e6:084d  MOV AX,0x2
  00e6:0850  POP BP
  00e6:0851  RET 0x8

FUN_00e6_0854:
  00e6:0854  PUSH BP
  00e6:0855  MOV BP,SP
  00e6:0857  MOV word ptr [0xbe],0x2
  00e6:085d  MOV word ptr [0xbc],0x0
  00e6:0863  MOV AX,[0xbc]
  00e6:0866  CMP word ptr [BP + 0x8],AX
  00e6:0869  JBE 0x00e6:0897
  00e6:086b  MOV CX,0x12
  00e6:086e  MUL CX
  00e6:0870  LES BX,[BP + 0x4]
  00e6:0873  MOV SI,AX
  00e6:0875  LES DX,ES:[BX + SI + 0x8]
  00e6:0879  MOV DI,ES
  00e6:087b  OR DI,DX
  00e6:087d  JZ 0x00e6:0891
  00e6:087f  PUSH ES
  00e6:0880  PUSH DX
  00e6:0881  CALLF 0x01fa:0090
  00e6:0886  CMP AX,-0x1
  00e6:0889  JG 0x00e6:0891
  00e6:088b  MOV word ptr [0xbe],0xfdf3
  00e6:0891  INC word ptr [0xbc]
  00e6:0895  JMP 0x00e6:0863
  00e6:0897  MOV AX,[0xbe]
  00e6:089a  POP BP
  00e6:089b  RET 0x6

FUN_00e6_089e:
  00e6:089e  PUSH BP
  00e6:089f  MOV BP,SP
  00e6:08a1  MOV AX,word ptr [BP + 0x6]
  00e6:08a4  OR AX,word ptr [BP + 0x4]
  00e6:08a7  JNZ 0x00e6:08af
  00e6:08a9  MOV AX,0x2
  00e6:08ac  JMP 0x00e6:09af
  00e6:08af  MOV word ptr [0xc8],0x2
  00e6:08b5  LES BX,[BP + 0x4]
  00e6:08b8  LES AX,ES:[BX]
  00e6:08bb  MOV DI,ES
  00e6:08bd  OR DI,AX
  00e6:08bf  JNZ 0x00e6:08c4
  00e6:08c1  JMP 0x00e6:0992
  00e6:08c4  MOV word ptr [0xc2],0x0
  00e6:08ca  MOV [0xc4],AX
  00e6:08cd  MOV word ptr [0xc6],ES
  00e6:08d1  LES BX,[BP + 0x4]
  00e6:08d4  MOV AX,word ptr ES:[BX + 0xc]
  00e6:08d8  CMP AX,word ptr [0xc2]
  00e6:08dc  JA 0x00e6:08e1
  00e6:08de  JMP 0x00e6:0970
  00e6:08e1  LES BX,[0xc4]
  00e6:08e5  LES AX,ES:[BX + 0x3]
  00e6:08e9  MOV DI,ES
  00e6:08eb  OR DI,AX
  00e6:08ed  JZ 0x00e6:0945
  00e6:08ef  LES BX,[0xc4]
  00e6:08f3  MOV AL,byte ptr ES:[BX + 0x1]
  00e6:08f7  TEST AL,0x2
  00e6:08f9  JZ 0x00e6:0945
  00e6:08fb  TEST AL,0x4
  00e6:08fd  JNZ 0x00e6:0921
  00e6:08ff  LES BX,ES:[BX + 0x3]
  00e6:0903  PUSH ES
  00e6:0904  PUSH BX
  00e6:0905  CALLF 0x01fa:0090
  00e6:090a  MOV [0xca],AX
  00e6:090d  CMP word ptr [0xc8],0x2
  00e6:0912  JL 0x00e6:0945
  00e6:0914  CMP AX,-0x1
  00e6:0917  JG 0x00e6:0945
  00e6:0919  MOV word ptr [0xc8],0xfde5
  00e6:091f  JMP 0x00e6:0945
  00e6:0921  LES BX,[0xc4]
  00e6:0925  LES BX,ES:[BX + 0x3]
  00e6:0929  PUSH ES
  00e6:092a  PUSH BX
  00e6:092b  CALLF 0x01f4:006c
  00e6:0930  MOV [0xca],AX
  00e6:0933  CMP word ptr [0xc8],0x2
  00e6:0938  JL 0x00e6:0945
  00e6:093a  CMP AX,-0x1
  00e6:093d  JG 0x00e6:0945
  00e6:093f  MOV word ptr [0xc8],0xfdd5
  00e6:0945  MOV AX,0x0
  00e6:0948  MOV DX,AX
  00e6:094a  LES BX,[0xc4]
  00e6:094e  MOV word ptr ES:[BX + 0x3],AX
  00e6:0952  MOV word ptr ES:[BX + 0x5],DX
  00e6:0956  PUSH ES
  00e6:0957  PUSH BX
  00e6:0958  MOV AX,0x7
  00e6:095b  PUSH AX
  00e6:095c  CALLF 0x01e2:0002
  00e6:0961  MOV word ptr [0xc4],BX
  00e6:0965  MOV word ptr [0xc6],ES
  00e6:0969  INC word ptr [0xc2]
  00e6:096d  JMP 0x00e6:08d1
  00e6:0970  LES BX,[BP + 0x4]
  00e6:0973  LES BX,ES:[BX]
  00e6:0976  PUSH ES
  00e6:0977  PUSH BX
  00e6:0978  CALLF 0x01fa:0090
  00e6:097d  MOV [0xca],AX
  00e6:0980  CMP word ptr [0xc8],0x2
  00e6:0985  JL 0x00e6:0992
  00e6:0987  CMP AX,-0x1
  00e6:098a  JG 0x00e6:0992
  00e6:098c  MOV word ptr [0xc8],0xfdf2
  00e6:0992  MOV AX,0x0
  00e6:0995  LES BX,[BP + 0x4]
  00e6:0998  MOV word ptr ES:[BX + 0xa],AX
  00e6:099c  MOV word ptr ES:[BX + 0xc],AX
  00e6:09a0  MOV AX,0x0
  00e6:09a3  MOV DX,AX
  00e6:09a5  MOV word ptr ES:[BX],AX
  00e6:09a8  MOV word ptr ES:[BX + 0x2],DX
  00e6:09ac  MOV AX,[0xc8]
  00e6:09af  POP BP
  00e6:09b0  RET 0x4

FUN_00e6_09b3:
  00e6:09b3  PUSH BP
  00e6:09b4  MOV BP,SP
  00e6:09b6  MOV AX,word ptr [BP + 0x6]
  00e6:09b9  OR AX,word ptr [BP + 0x4]
  00e6:09bc  JNZ 0x00e6:09c4
  00e6:09be  MOV AX,0x2
  00e6:09c1  JMP 0x00e6:0bb7
  00e6:09c4  MOV word ptr [0xd0],0x2
  00e6:09ca  LES BX,[BP + 0x4]
  00e6:09cd  LES AX,ES:[BX + 0x6]
  00e6:09d1  MOV DI,ES
  00e6:09d3  OR DI,AX
  00e6:09d5  JZ 0x00e6:0a17
  00e6:09d7  LES BX,[BP + 0x4]
  00e6:09da  PUSH word ptr ES:[BX + 0x4]
  00e6:09de  LES BX,ES:[BX + 0x6]
  00e6:09e2  PUSH ES
  00e6:09e3  PUSH BX
  00e6:09e4  CALL 0x00e6:0854
  00e6:09e7  MOV [0xd2],AX
  00e6:09ea  CMP word ptr [0xd0],0x2
  00e6:09ef  JL 0x00e6:09f4
  00e6:09f1  MOV [0xd0],AX
  00e6:09f4  LES BX,[BP + 0x4]
  00e6:09f7  LES BX,ES:[BX + 0x6]
  00e6:09fb  PUSH ES
  00e6:09fc  PUSH BX
  00e6:09fd  CALLF 0x01fa:0090
  00e6:0a02  MOV [0xd2],AX
  00e6:0a05  CMP word ptr [0xd0],0x2
  00e6:0a0a  JL 0x00e6:0a17
  00e6:0a0c  CMP AX,-0x1
  00e6:0a0f  JG 0x00e6:0a17
  00e6:0a11  MOV word ptr [0xd0],0xfdf3
  00e6:0a17  LES BX,[BP + 0x4]
  00e6:0a1a  LES AX,ES:[BX + 0x10]
  00e6:0a1e  MOV DI,ES
  00e6:0a20  OR DI,AX
  00e6:0a22  JZ 0x00e6:0a64
  00e6:0a24  LES BX,[BP + 0x4]
  00e6:0a27  PUSH word ptr ES:[BX + 0xe]
  00e6:0a2b  LES BX,ES:[BX + 0x10]
  00e6:0a2f  PUSH ES
  00e6:0a30  PUSH BX
  00e6:0a31  CALL 0x00e6:0854
  00e6:0a34  MOV [0xd2],AX
  00e6:0a37  CMP word ptr [0xd0],0x2
  00e6:0a3c  JL 0x00e6:0a41
  00e6:0a3e  MOV [0xd0],AX
  00e6:0a41  LES BX,[BP + 0x4]
  00e6:0a44  LES BX,ES:[BX + 0x10]
  00e6:0a48  PUSH ES
  00e6:0a49  PUSH BX
  00e6:0a4a  CALLF 0x01fa:0090
  00e6:0a4f  MOV [0xd2],AX
  00e6:0a52  CMP word ptr [0xd0],0x2
  00e6:0a57  JL 0x00e6:0a64
  00e6:0a59  CMP AX,-0x1
  00e6:0a5c  JG 0x00e6:0a64
  00e6:0a5e  MOV word ptr [0xd0],0xfdf3
  00e6:0a64  LES BX,[BP + 0x4]
  00e6:0a67  LES AX,ES:[BX + 0x20]
  00e6:0a6b  MOV DI,ES
  00e6:0a6d  OR DI,AX
  00e6:0a6f  JZ 0x00e6:0aa6
  00e6:0a71  PUSH ES
  00e6:0a72  PUSH AX
  00e6:0a73  CALL 0x00e6:089e
  00e6:0a76  MOV [0xd2],AX
  00e6:0a79  CMP word ptr [0xd0],0x2
  00e6:0a7e  JL 0x00e6:0a83
  00e6:0a80  MOV [0xd0],AX
  00e6:0a83  LES BX,[BP + 0x4]
  00e6:0a86  LES BX,ES:[BX + 0x20]
  00e6:0a8a  PUSH ES
  00e6:0a8b  PUSH BX
  00e6:0a8c  CALLF 0x01fa:0090
  00e6:0a91  MOV [0xd2],AX
  00e6:0a94  CMP word ptr [0xd0],0x2
  00e6:0a99  JL 0x00e6:0aa6
  00e6:0a9b  CMP AX,-0x1
  00e6:0a9e  JG 0x00e6:0aa6
  00e6:0aa0  MOV word ptr [0xd0],0xfdf3
  00e6:0aa6  LES BX,[BP + 0x4]
  00e6:0aa9  LES AX,ES:[BX + 0x24]
  00e6:0aad  MOV DI,ES
  00e6:0aaf  OR DI,AX
  00e6:0ab1  JZ 0x00e6:0ae8
  00e6:0ab3  PUSH ES
  00e6:0ab4  PUSH AX
  00e6:0ab5  CALL 0x00e6:089e
  00e6:0ab8  MOV [0xd2],AX
  00e6:0abb  CMP word ptr [0xd0],0x2
  00e6:0ac0  JL 0x00e6:0ac5
  00e6:0ac2  MOV [0xd0],AX
  00e6:0ac5  LES BX,[BP + 0x4]
  00e6:0ac8  LES BX,ES:[BX + 0x24]
  00e6:0acc  PUSH ES
  00e6:0acd  PUSH BX
  00e6:0ace  CALLF 0x01fa:0090
  00e6:0ad3  MOV [0xd2],AX
  00e6:0ad6  CMP word ptr [0xd0],0x2
  00e6:0adb  JL 0x00e6:0ae8
  00e6:0add  CMP AX,-0x1
  00e6:0ae0  JG 0x00e6:0ae8
  00e6:0ae2  MOV word ptr [0xd0],0xfdf3
  00e6:0ae8  LES BX,[BP + 0x4]
  00e6:0aeb  LES AX,ES:[BX + 0x18]
  00e6:0aef  MOV DI,ES
  00e6:0af1  OR DI,AX
  00e6:0af3  JZ 0x00e6:0b6c
  00e6:0af5  MOV [0xcc],AX
  00e6:0af8  MOV word ptr [0xce],ES
  00e6:0afc  MOV BX,AX
  00e6:0afe  LES CX,ES:[BX + 0xa]
  00e6:0b02  MOV AX,ES
  00e6:0b04  OR AX,CX
  00e6:0b06  JZ 0x00e6:0b24
  00e6:0b08  PUSH ES
  00e6:0b09  PUSH CX
  00e6:0b0a  CALLF 0x01fa:0090
  00e6:0b0f  MOV [0xd2],AX
  00e6:0b12  CMP word ptr [0xd0],0x2
  00e6:0b17  JL 0x00e6:0b24
  00e6:0b19  CMP AX,-0x1
  00e6:0b1c  JG 0x00e6:0b24
  00e6:0b1e  MOV word ptr [0xd0],0xfdf3
  00e6:0b24  LES BX,[0xcc]
  00e6:0b28  MOV AX,word ptr ES:[BX + 0x14]
  00e6:0b2c  MOV DX,word ptr ES:[BX + 0x16]
  00e6:0b30  OR DX,AX
  00e6:0b32  JZ 0x00e6:0b60
  00e6:0b34  LES BX,ES:[BX + 0x10]
  00e6:0b38  PUSH ES
  00e6:0b39  PUSH BX
  00e6:0b3a  LES BX,[0xcc]
  00e6:0b3e  PUSH word ptr ES:[BX + 0x16]
  00e6:0b42  PUSH word ptr ES:[BX + 0x14]
  00e6:0b46  CALLF 0x01f3:002d
  00e6:0b4b  MOV [0xd2],AX
  00e6:0b4e  CMP word ptr [0xd0],0x2
  00e6:0b53  JL 0x00e6:0b60
  00e6:0b55  CMP AX,-0x1
  00e6:0b58  JG 0x00e6:0b60
  00e6:0b5a  MOV word ptr [0xd2],0xfdd9
  00e6:0b60  LES BX,[0xcc]
  00e6:0b64  LES AX,ES:[BX + 0x10]
  00e6:0b68  MOV DI,ES
  00e6:0b6a  OR DI,AX
  00e6:0b6c  JZ 0x00e6:0b8a
  00e6:0b6e  PUSH ES
  00e6:0b6f  PUSH AX
  00e6:0b70  CALLF 0x01f3:0009
  00e6:0b75  MOV [0xd2],AX
  00e6:0b78  CMP word ptr [0xd0],0x2
  00e6:0b7d  JL 0x00e6:0b8a
  00e6:0b7f  CMP AX,-0x1
  00e6:0b82  JG 0x00e6:0b8a
  00e6:0b84  MOV word ptr [0xd0],0xfdfb
  00e6:0b8a  MOV AL,0x0
  00e6:0b8c  LES DI,[BP + 0x4]
  00e6:0b8f  MOV CX,0x42
  00e6:0b92  CLD
  00e6:0b93  STOSB.REP ES:DI
  00e6:0b95  LES BX,[BP + 0x4]
  00e6:0b98  PUSH ES
  00e6:0b99  PUSH BX
  00e6:0b9a  CALLF 0x01fa:0090
  00e6:0b9f  MOV [0xd2],AX
  00e6:0ba2  CMP word ptr [0xd0],0x2
  00e6:0ba7  JL 0x00e6:0bb4
  00e6:0ba9  CMP AX,-0x1
  00e6:0bac  JG 0x00e6:0bb4
  00e6:0bae  MOV word ptr [0xd0],0xfdf3
  00e6:0bb4  MOV AX,[0xd0]
  00e6:0bb7  POP BP
  00e6:0bb8  RET 0x4

FUN_00e6_0bbb:
  00e6:0bbb  PUSH BP
  00e6:0bbc  MOV BP,SP
  00e6:0bbe  CMP word ptr [BP + 0x6],0x0
  00e6:0bc2  JZ 0x00e6:0bd1
  00e6:0bc4  MOV AX,word ptr [BP + 0xa]
  00e6:0bc7  OR AX,word ptr [BP + 0x8]
  00e6:0bca  JNZ 0x00e6:0bd1
  00e6:0bcc  MOV AX,0x106
  00e6:0bcf  JMP 0x00e6:0c2d
  00e6:0bd1  CMP word ptr [BP + 0x6],0x1
  00e6:0bd5  JBE 0x00e6:0bdc
  00e6:0bd7  MOV AX,0xfdfd
  00e6:0bda  JMP 0x00e6:0c2d
  00e6:0bdc  MOV AX,0x0
  00e6:0bdf  MOV DX,AX
  00e6:0be1  MOV [0xd4],AX
  00e6:0be4  MOV word ptr [0xd6],DX
  00e6:0be8  MOV AX,0xd4
  00e6:0beb  PUSH DS
  00e6:0bec  PUSH AX
  00e6:0bed  MOV AX,0x0
  00e6:0bf0  PUSH AX
  00e6:0bf1  MOV AX,0x11
  00e6:0bf4  PUSH AX
  00e6:0bf5  MOV AX,0x0
  00e6:0bf8  PUSH AX
  00e6:0bf9  CALLF 0x01fa:0087
  00e6:0bfe  MOV [0xe6],AX
  00e6:0c01  CMP AX,-0x1
  00e6:0c04  JG 0x00e6:0c0b
  00e6:0c06  MOV AX,0xfdfe
  00e6:0c09  JMP 0x00e6:0c2d
  00e6:0c0b  MOV AL,0x0
  00e6:0c0d  LES DI,[0xd4]
  00e6:0c11  MOV CX,0x11
  00e6:0c14  CLD
  00e6:0c15  STOSB.REP ES:DI
  00e6:0c17  LES BX,[0xd4]
  00e6:0c1b  PUSH ES
  00e6:0c1c  PUSH BX
  00e6:0c1d  CALLF 0x01f3:0000
  00e6:0c22  MOV [0xe6],AX
  00e6:0c25  CMP AX,-0x1
  00e6:0c28  JG 0x00e6:0c30
  00e6:0c2a  MOV AX,0xfdfc
  00e6:0c2d  JMP 0x00e6:0d80
  00e6:0c30  LES BX,[BP + 0x10]
  00e6:0c33  PUSH ES
  00e6:0c34  PUSH BX
  00e6:0c35  CALL 0x00e6:05f1
  00e6:0c38  MOV [0xe6],AX
  00e6:0c3b  CMP AX,-0x1
  00e6:0c3e  JG 0x00e6:0c43
  00e6:0c40  JMP 0x00e6:0d17
  00e6:0c43  MOV word ptr [0xe6],0x2
  00e6:0c49  MOV word ptr [0xe4],0x0
  00e6:0c4f  MOV AX,[0xe4]
  00e6:0c52  CMP word ptr [BP + 0x6],AX
  00e6:0c55  JBE 0x00e6:0c92
  00e6:0c57  CMP word ptr [0xe6],0x2
  00e6:0c5c  JL 0x00e6:0c92
  00e6:0c5e  SHL AX,0x1
  00e6:0c60  SHL AX,0x1
  00e6:0c62  LES BX,[BP + 0x8]
  00e6:0c65  MOV SI,AX
  00e6:0c67  LES AX,ES:[BX + SI]
  00e6:0c6a  PUSH ES
  00e6:0c6b  LES BX,[0xd4]
  00e6:0c6f  MOV word ptr ES:[BX + 0x4],AX
  00e6:0c73  POP DX
  00e6:0c74  MOV word ptr ES:[BX + 0x6],DX
  00e6:0c78  LES SI,[BP + 0x10]
  00e6:0c7b  LES BX,ES:[SI]
  00e6:0c7e  PUSH ES
  00e6:0c7f  PUSH BX
  00e6:0c80  LES BX,[0xd4]
  00e6:0c84  PUSH ES
  00e6:0c85  PUSH BX
  00e6:0c86  CALL 0x00e6:07c8
  00e6:0c89  MOV [0xe6],AX
  00e6:0c8c  INC word ptr [0xe4]
  00e6:0c90  JMP 0x00e6:0c4f
  00e6:0c92  CMP word ptr [0xe6],0x2
  00e6:0c97  JL 0x00e6:0cf0
  00e6:0c99  LES BX,[BP + 0x10]
  00e6:0c9c  LES BX,ES:[BX]
  00e6:0c9f  MOV word ptr [0xd8],BX
  00e6:0ca3  MOV word ptr [0xda],ES
  00e6:0ca7  LES BX,ES:[BX + 0x18]
  00e6:0cab  MOV word ptr [0xdc],BX
  00e6:0caf  MOV word ptr [0xde],ES
  00e6:0cb3  PUSH ES
  00e6:0cb4  LES SI,[0xd4]
  00e6:0cb8  LES AX,ES:[SI]
  00e6:0cbb  PUSH ES
  00e6:0cbc  MOV ES,word ptr [BP + -0x2]
  00e6:0cbf  MOV word ptr ES:[BX + 0x10],AX
  00e6:0cc3  POP DX
  00e6:0cc4  MOV word ptr ES:[BX + 0x12],DX
  00e6:0cc8  LES SI,[0xd4]
  00e6:0ccc  MOV AX,word ptr ES:[SI + 0x8]
  00e6:0cd0  MOV DX,word ptr ES:[SI + 0xa]
  00e6:0cd4  POP ES
  00e6:0cd5  MOV word ptr ES:[BX + 0x14],AX
  00e6:0cd9  MOV word ptr ES:[BX + 0x16],DX
  00e6:0cdd  LES BX,ES:[BX + 0x4]
  00e6:0ce1  MOV word ptr [0xe0],BX
  00e6:0ce5  MOV word ptr [0xe2],ES
  00e6:0ce9  MOV AL,byte ptr [BP + 0x4]
  00e6:0cec  MOV byte ptr ES:[BX + 0x9],AL
  00e6:0cf0  LES BX,[0xd4]
  00e6:0cf4  PUSH ES
  00e6:0cf5  PUSH BX
  00e6:0cf6  CALLF 0x01fa:0090
  00e6:0cfb  MOV [0xe8],AX
  00e6:0cfe  CMP word ptr [0xe6],0x2
  00e6:0d03  JL 0x00e6:0d10
  00e6:0d05  CMP AX,-0x1
  00e6:0d08  JG 0x00e6:0d10
  00e6:0d0a  MOV word ptr [0xe6],0xfdfa
  00e6:0d10  CMP word ptr [0xe6],-0x1
  00e6:0d15  JG 0x00e6:0d39
  00e6:0d17  LES BX,[BP + 0x10]
  00e6:0d1a  LES BX,ES:[BX]
  00e6:0d1d  PUSH ES
  00e6:0d1e  PUSH BX
  00e6:0d1f  CALL 0x00e6:09b3
  00e6:0d22  MOV [0xe8],AX
  00e6:0d25  MOV AX,0x0
  00e6:0d28  MOV DX,AX
  00e6:0d2a  LES BX,[BP + 0x10]
  00e6:0d2d  MOV word ptr ES:[BX],AX
  00e6:0d30  MOV word ptr ES:[BX + 0x2],DX
  00e6:0d34  MOV AX,[0xe6]
  00e6:0d37  JMP 0x00e6:0d80
  00e6:0d39  LES BX,[BP + 0xc]
  00e6:0d3c  PUSH ES
  00e6:0d3d  PUSH BX
  00e6:0d3e  CALLF 0x01f5:0000
  00e6:0d43  MOV [0xe6],AX
  00e6:0d46  CMP AX,-0x1
  00e6:0d49  JG 0x00e6:0d6d
  00e6:0d4b  LES BX,[BP + 0x10]
  00e6:0d4e  LES BX,ES:[BX]
  00e6:0d51  PUSH ES
  00e6:0d52  PUSH BX
  00e6:0d53  CALL 0x00e6:09b3
  00e6:0d56  MOV [0xe8],AX
  00e6:0d59  MOV AX,0x0
  00e6:0d5c  MOV DX,AX
  00e6:0d5e  LES BX,[BP + 0x10]
  00e6:0d61  MOV word ptr ES:[BX],AX
  00e6:0d64  MOV word ptr ES:[BX + 0x2],DX
  00e6:0d68  MOV AX,0xfdf5
  00e6:0d6b  JMP 0x00e6:0d80
  00e6:0d6d  LES AX,[BP + 0xc]
  00e6:0d70  PUSH ES
  00e6:0d71  LES BX,[0xdc]
  00e6:0d75  MOV word ptr ES:[BX],AX
  00e6:0d78  POP DX
  00e6:0d79  MOV word ptr ES:[BX + 0x2],DX
  00e6:0d7d  MOV AX,0x2
  00e6:0d80  POP BP
  00e6:0d81  RET 0x10
