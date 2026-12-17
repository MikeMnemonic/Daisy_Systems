
FUN_01ae_0002:
  01ae:0002  PUSH BP
  01ae:0003  MOV BP,SP
  01ae:0005  PUSH CX
  01ae:0006  PUSH CX
  01ae:0007  LES BX,[BP + 0x16]
  01ae:000a  LES BX,ES:[BX + 0x2]
  01ae:000e  MOV word ptr [BP + -0x4],BX
  01ae:0011  MOV word ptr [BP + -0x2],ES
  01ae:0014  MOV AX,word ptr ES:[BX + 0x6c]
  01ae:0018  OR AX,word ptr ES:[BX + 0x6a]
  01ae:001c  JZ 0x01ae:007c
  01ae:001e  LES BX,[BP + -0x4]
  01ae:0021  LES BX,ES:[BX + 0x6a]
  01ae:0025  PUSH ES
  01ae:0026  PUSH BX
  01ae:0027  LES BX,[BP + 0x12]
  01ae:002a  PUSH ES
  01ae:002b  PUSH BX
  01ae:002c  MOV AL,byte ptr [BP + 0x10]
  01ae:002f  MOV AH,0x0
  01ae:0031  PUSH AX
  01ae:0032  CALLF 0x01e4:0002
  01ae:0037  LES BX,[BP + -0x4]
  01ae:003a  LES BX,ES:[BX + 0x6a]
  01ae:003e  PUSH ES
  01ae:003f  PUSH BX
  01ae:0040  LES BX,[BP + 0xc]
  01ae:0043  PUSH ES
  01ae:0044  PUSH BX
  01ae:0045  MOV AL,byte ptr [BP + 0xa]
  01ae:0048  MOV AH,0x0
  01ae:004a  PUSH AX
  01ae:004b  CALLF 0x01e4:0002
  01ae:0050  LES BX,[BP + -0x4]
  01ae:0053  LES BX,ES:[BX + 0x6a]
  01ae:0057  PUSH ES
  01ae:0058  PUSH BX
  01ae:0059  LES BX,[BP + 0x6]
  01ae:005c  PUSH ES
  01ae:005d  PUSH BX
  01ae:005e  MOV AL,byte ptr [BP + 0x4]
  01ae:0061  MOV AH,0x0
  01ae:0063  PUSH AX
  01ae:0064  CALLF 0x01e4:0002
  01ae:0069  LES BX,[BP + -0x4]
  01ae:006c  LES BX,ES:[BX + 0x6a]
  01ae:0070  PUSH ES
  01ae:0071  PUSH BX
  01ae:0072  CALLF 0x01e4:002e
  01ae:0077  CALLF 0x01fa:0000
  01ae:007c  MOV SP,BP
  01ae:007e  POP BP
  01ae:007f  RET 0x16

DEPR01_08_JAN_85_0082:
  01ae:0082  PUSH DS
  01ae:0083  MOV DS,word ptr CS:[0x0]
  01ae:0088  PUSH BP
  01ae:0089  MOV BP,SP
  01ae:008b  SUB SP,0x28
  01ae:008e  MOV AL,0x0
  01ae:0090  MOV byte ptr [BP + -0x27],AL
  01ae:0093  MOV byte ptr [BP + -0x25],AL
  01ae:0096  MOV byte ptr [BP + -0x26],AL
  01ae:0099  MOV word ptr [BP + -0x1a],0x2
  01ae:009e  MOV AH,0x0
  01ae:00a0  MOV word ptr [BP + -0x1e],AX
  01ae:00a3  MOV word ptr [BP + -0x1c],AX
  01ae:00a6  LEA AX,[BP + -0x14]
  01ae:00a9  PUSH SS
  01ae:00aa  PUSH AX
  01ae:00ab  CALLF 0x01f3:0000
  01ae:00b0  MOV CX,0xffff
  01ae:00b3  CMP AX,CX
  01ae:00b5  JG 0x01ae:00ba
  01ae:00b7  JMP 0x01ae:01c3
  01ae:00ba  LES BX,[BP + 0x10]
  01ae:00bd  CMP byte ptr ES:[BX],0x0
  01ae:00c1  JNZ 0x01ae:00c6
  01ae:00c3  JMP 0x01ae:02ee
  01ae:00c6  MOV word ptr [BP + -0x20],0x0
  01ae:00cb  LES BX,[BP + 0x10]
  01ae:00ce  MOV AL,byte ptr ES:[BX]
  01ae:00d1  DEC AL
  01ae:00d3  MOV AH,0x0
  01ae:00d5  MOV CX,word ptr [BP + -0x20]
  01ae:00d8  CMP AX,CX
  01ae:00da  JNC 0x01ae:00df
  01ae:00dc  JMP 0x01ae:01b2
  01ae:00df  LES BX,[BP + -0x14]
  01ae:00e2  PUSH ES
  01ae:00e3  PUSH BX
  01ae:00e4  SHL CX,0x1
  01ae:00e6  SHL CX,0x1
  01ae:00e8  MOV SI,CX
  01ae:00ea  LES BX,[BP + 0x14]
  01ae:00ed  LES BX,ES:[BX + SI]
  01ae:00f0  PUSH ES
  01ae:00f1  PUSH BX
  01ae:00f2  LEA AX,[BP + -0x10]
  01ae:00f5  PUSH SS
  01ae:00f6  PUSH AX
  01ae:00f7  CALLF 0x01f3:00f3
  01ae:00fc  CMP AX,0x2
  01ae:00ff  JZ 0x01ae:0104
  01ae:0101  JMP 0x01ae:01a7
  01ae:0104  MOV CX,word ptr [BP + -0x1e]
  01ae:0107  MOV AX,word ptr [BP + -0x20]
  01ae:010a  CMP CX,AX
  01ae:010c  JNC 0x01ae:0149
  01ae:010e  SHL CX,0x1
  01ae:0110  SHL CX,0x1
  01ae:0112  LES BX,[BP + 0x14]
  01ae:0115  MOV SI,CX
  01ae:0117  LES DX,ES:[BX + SI]
  01ae:011a  MOV word ptr [BP + -0x18],DX
  01ae:011d  MOV word ptr [BP + -0x16],ES
  01ae:0120  SHL AX,0x1
  01ae:0122  SHL AX,0x1
  01ae:0124  MOV DI,AX
  01ae:0126  LES BX,[BP + 0x14]
  01ae:0129  PUSH ES
  01ae:012a  LES DX,ES:[BX + DI]
  01ae:012d  PUSH ES
  01ae:012e  MOV ES,word ptr [BP + -0x2a]
  01ae:0131  MOV word ptr ES:[BX + SI],DX
  01ae:0134  POP AX
  01ae:0135  MOV word ptr ES:[BX + SI + 0x2],AX
  01ae:0139  LES AX,[BP + -0x18]
  01ae:013c  PUSH ES
  01ae:013d  MOV ES,word ptr [BP + -0x2a]
  01ae:0140  MOV word ptr ES:[BX + DI],AX
  01ae:0143  POP DX
  01ae:0144  MOV word ptr ES:[BX + DI + 0x2],DX
  01ae:0148  POP CX
  01ae:0149  MOV AX,word ptr [BP + -0x2]
  01ae:014c  OR AX,word ptr [BP + -0x4]
  01ae:014f  JZ 0x01ae:019f
  01ae:0151  MOV CX,word ptr [BP + -0x1c]
  01ae:0154  MOV AX,word ptr [BP + -0x1e]
  01ae:0157  CMP CX,AX
  01ae:0159  JNC 0x01ae:0196
  01ae:015b  SHL CX,0x1
  01ae:015d  SHL CX,0x1
  01ae:015f  LES BX,[BP + 0x14]
  01ae:0162  MOV SI,CX
  01ae:0164  LES DX,ES:[BX + SI]
  01ae:0167  MOV word ptr [BP + -0x18],DX
  01ae:016a  MOV word ptr [BP + -0x16],ES
  01ae:016d  SHL AX,0x1
  01ae:016f  SHL AX,0x1
  01ae:0171  MOV DI,AX
  01ae:0173  LES BX,[BP + 0x14]
  01ae:0176  PUSH ES
  01ae:0177  LES DX,ES:[BX + DI]
  01ae:017a  PUSH ES
  01ae:017b  MOV ES,word ptr [BP + -0x2a]
  01ae:017e  MOV word ptr ES:[BX + SI],DX
  01ae:0181  POP AX
  01ae:0182  MOV word ptr ES:[BX + SI + 0x2],AX
  01ae:0186  LES AX,[BP + -0x18]
  01ae:0189  PUSH ES
  01ae:018a  MOV ES,word ptr [BP + -0x2a]
  01ae:018d  MOV word ptr ES:[BX + DI],AX
  01ae:0190  POP DX
  01ae:0191  MOV word ptr ES:[BX + DI + 0x2],DX
  01ae:0195  POP CX
  01ae:0196  INC word ptr [BP + -0x1c]
  01ae:0199  MOV byte ptr [BP + -0x27],0xff
  01ae:019d  JMP 0x01ae:01a2
  01ae:019f  INC byte ptr [BP + -0x26]
  01ae:01a2  INC word ptr [BP + -0x1e]
  01ae:01a5  JMP 0x01ae:01aa
  01ae:01a7  INC byte ptr [BP + -0x25]
  01ae:01aa  INC word ptr [BP + -0x20]
  01ae:01ad  JZ 0x01ae:01b2
  01ae:01af  JMP 0x01ae:00cb
  01ae:01b2  LES BX,[BP + -0x14]
  01ae:01b5  PUSH ES
  01ae:01b6  PUSH BX
  01ae:01b7  CALLF 0x01f3:0009
  01ae:01bc  MOV CX,0xffff
  01ae:01bf  CMP AX,CX
  01ae:01c1  JG 0x01ae:01c8
  01ae:01c3  MOV AX,CX
  01ae:01c5  JMP 0x01ae:035c
  01ae:01c8  MOV AL,byte ptr [BP + -0x26]
  01ae:01cb  OR AL,AL
  01ae:01cd  JNZ 0x01ae:01d2
  01ae:01cf  JMP 0x01ae:025c
  01ae:01d2  LES BX,[BP + 0x10]
  01ae:01d5  CMP byte ptr ES:[BX],AL
  01ae:01d8  JBE 0x01ae:023a
  01ae:01da  MOV BX,0x2b
  01ae:01dd  MOV word ptr [BP + -0x24],BX
  01ae:01e0  MOV word ptr [BP + -0x22],DS
  01ae:01e3  CMP AL,0xa
  01ae:01e5  JNC 0x01ae:01f2
  01ae:01e7  MOV byte ptr [BX + 0x9],0x20
  01ae:01eb  ADD AL,0x30
  01ae:01ed  MOV byte ptr [BX + 0xa],AL
  01ae:01f0  JMP 0x01ae:0205
  01ae:01f2  LES BX,[BP + -0x24]
  01ae:01f5  MOV byte ptr ES:[BX + 0x9],0x31
  01ae:01fa  MOV AL,byte ptr [BP + -0x26]
  01ae:01fd  SUB AL,0xa
  01ae:01ff  ADD AL,0x30
  01ae:0201  MOV byte ptr ES:[BX + 0xa],AL
  01ae:0205  CMP byte ptr [BP + -0x26],0x1
  01ae:0209  JBE 0x01ae:021a
  01ae:020b  LES BX,[BP + 0x18]
  01ae:020e  PUSH ES
  01ae:020f  PUSH BX
  01ae:0210  LES BX,[BP + -0x24]
  01ae:0213  PUSH ES
  01ae:0214  PUSH BX
  01ae:0215  MOV AX,0x30
  01ae:0218  JMP 0x01ae:0247
  01ae:021a  LES BX,[BP + 0x18]
  01ae:021d  PUSH ES
  01ae:021e  PUSH BX
  01ae:021f  LES BX,[BP + -0x24]
  01ae:0222  PUSH ES
  01ae:0223  PUSH BX
  01ae:0224  MOV AX,0x30
  01ae:0227  PUSH AX
  01ae:0228  LES BX,[BP + 0xa]
  01ae:022b  PUSH ES
  01ae:022c  PUSH BX
  01ae:022d  PUSH word ptr [BP + 0x8]
  01ae:0230  MOV AX,0xa3
  01ae:0233  PUSH DS
  01ae:0234  PUSH AX
  01ae:0235  MOV AX,0x18
  01ae:0238  JMP 0x01ae:0258
  01ae:023a  LES BX,[BP + 0x18]
  01ae:023d  PUSH ES
  01ae:023e  PUSH BX
  01ae:023f  MOV AX,0x0
  01ae:0242  PUSH DS
  01ae:0243  PUSH AX
  01ae:0244  MOV AX,0x2b
  01ae:0247  PUSH AX
  01ae:0248  LES BX,[BP + 0xa]
  01ae:024b  PUSH ES
  01ae:024c  PUSH BX
  01ae:024d  PUSH word ptr [BP + 0x8]
  01ae:0250  MOV AX,0x8a
  01ae:0253  PUSH DS
  01ae:0254  PUSH AX
  01ae:0255  MOV AX,0x19
  01ae:0258  PUSH AX
  01ae:0259  CALL 0x01ae:0002
  01ae:025c  MOV AL,byte ptr [BP + -0x25]
  01ae:025f  OR AL,AL
  01ae:0261  JNZ 0x01ae:0266
  01ae:0263  JMP 0x01ae:0310
  01ae:0266  LES BX,[BP + 0x10]
  01ae:0269  CMP byte ptr ES:[BX],AL
  01ae:026c  JBE 0x01ae:02ce
  01ae:026e  MOV BX,0x2b
  01ae:0271  MOV word ptr [BP + -0x24],BX
  01ae:0274  MOV word ptr [BP + -0x22],DS
  01ae:0277  CMP AL,0xa
  01ae:0279  JNC 0x01ae:0286
  01ae:027b  MOV byte ptr [BX + 0x9],0x20
  01ae:027f  ADD AL,0x30
  01ae:0281  MOV byte ptr [BX + 0xa],AL
  01ae:0284  JMP 0x01ae:0299
  01ae:0286  LES BX,[BP + -0x24]
  01ae:0289  MOV byte ptr ES:[BX + 0x9],0x31
  01ae:028e  MOV AL,byte ptr [BP + -0x25]
  01ae:0291  SUB AL,0xa
  01ae:0293  ADD AL,0x30
  01ae:0295  MOV byte ptr ES:[BX + 0xa],AL
  01ae:0299  CMP byte ptr [BP + -0x25],0x1
  01ae:029d  JBE 0x01ae:02ae
  01ae:029f  LES BX,[BP + 0x18]
  01ae:02a2  PUSH ES
  01ae:02a3  PUSH BX
  01ae:02a4  LES BX,[BP + -0x24]
  01ae:02a7  PUSH ES
  01ae:02a8  PUSH BX
  01ae:02a9  MOV AX,0x30
  01ae:02ac  JMP 0x01ae:02db
  01ae:02ae  LES BX,[BP + 0x18]
  01ae:02b1  PUSH ES
  01ae:02b2  PUSH BX
  01ae:02b3  LES BX,[BP + -0x24]
  01ae:02b6  PUSH ES
  01ae:02b7  PUSH BX
  01ae:02b8  MOV AX,0x30
  01ae:02bb  PUSH AX
  01ae:02bc  LES BX,[BP + 0xa]
  01ae:02bf  PUSH ES
  01ae:02c0  PUSH BX
  01ae:02c1  PUSH word ptr [BP + 0x8]
  01ae:02c4  MOV AX,0xd7
  01ae:02c7  PUSH DS
  01ae:02c8  PUSH AX
  01ae:02c9  MOV AX,0x1e
  01ae:02cc  JMP 0x01ae:030c
  01ae:02ce  LES BX,[BP + 0x18]
  01ae:02d1  PUSH ES
  01ae:02d2  PUSH BX
  01ae:02d3  MOV AX,0x0
  01ae:02d6  PUSH DS
  01ae:02d7  PUSH AX
  01ae:02d8  MOV AX,0x2b
  01ae:02db  PUSH AX
  01ae:02dc  LES BX,[BP + 0xa]
  01ae:02df  PUSH ES
  01ae:02e0  PUSH BX
  01ae:02e1  PUSH word ptr [BP + 0x8]
  01ae:02e4  MOV AX,0xbb
  01ae:02e7  PUSH DS
  01ae:02e8  PUSH AX
  01ae:02e9  MOV AX,0x1c
  01ae:02ec  JMP 0x01ae:030c
  01ae:02ee  LES BX,[BP + 0x18]
  01ae:02f1  PUSH ES
  01ae:02f2  PUSH BX
  01ae:02f3  MOV AX,0x5b
  01ae:02f6  PUSH DS
  01ae:02f7  PUSH AX
  01ae:02f8  MOV AX,0x2f
  01ae:02fb  PUSH AX
  01ae:02fc  LES BX,[BP + 0xa]
  01ae:02ff  PUSH ES
  01ae:0300  PUSH BX
  01ae:0301  PUSH word ptr [BP + 0x8]
  01ae:0304  MOV AX,0xf5
  01ae:0307  PUSH DS
  01ae:0308  PUSH AX
  01ae:0309  MOV AX,0x10
  01ae:030c  PUSH AX
  01ae:030d  CALL 0x01ae:0002
  01ae:0310  MOV BL,byte ptr [BP + 0xe]
  01ae:0313  MOV BH,0x0
  01ae:0315  SHL BX,0x1
  01ae:0317  JMP word ptr CS:[BX + 0x31c]
  01ae:0322  MOV AX,0x1
  01ae:0325  CMP word ptr [BP + -0x1e],AX
  01ae:0328  JC 0x01ae:0359
  01ae:032a  LES BX,[BP + 0x10]
  01ae:032d  MOV byte ptr ES:[BX],AL
  01ae:0330  JMP 0x01ae:0354
  01ae:0332  MOV AL,byte ptr [BP + -0x27]
  01ae:0335  RCR AL,0x1
  01ae:0337  JNC 0x01ae:0359
  01ae:0339  LES BX,[BP + 0x10]
  01ae:033c  MOV byte ptr ES:[BX],0x1
  01ae:0340  JMP 0x01ae:0354
  01ae:0342  MOV CX,word ptr [BP + -0x1e]
  01ae:0345  MOV AL,byte ptr [BP + -0x26]
  01ae:0348  MOV AH,0x0
  01ae:034a  SUB CX,AX
  01ae:034c  JZ 0x01ae:0359
  01ae:034e  LES BX,[BP + 0x10]
  01ae:0351  MOV byte ptr ES:[BX],CL
  01ae:0354  MOV AX,0x2
  01ae:0357  JMP 0x01ae:035c
  01ae:0359  MOV AX,0xffff
  01ae:035c  MOV SP,BP
  01ae:035e  POP BP
  01ae:035f  POP DS
  01ae:0360  RETF 0x14
