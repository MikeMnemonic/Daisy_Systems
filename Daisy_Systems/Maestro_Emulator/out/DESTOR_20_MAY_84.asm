
FUN_008d_0002:
  008d:0002  PUSH BP
  008d:0003  MOV BP,SP
  008d:0005  LES AX,[BP + 0x4]
  008d:0008  PUSH ES
  008d:0009  PUSH AX
  008d:000a  MOV BX,AX
  008d:000c  MOV AL,byte ptr ES:[BX]
  008d:000f  DEC AL
  008d:0011  MOV CL,0x14
  008d:0013  MUL CL
  008d:0015  ADD AX,0x5
  008d:0018  PUSH AX
  008d:0019  CALLF 0x01e2:0002
  008d:001e  POP BP
  008d:001f  RET 0x4

FUN_008d_0022:
  008d:0022  PUSH BP
  008d:0023  MOV BP,SP
  008d:0025  LES BX,[BP + 0xa]
  008d:0028  MOV CL,byte ptr ES:[BX]
  008d:002b  MOV CH,0x0
  008d:002d  LEA DI,[BX + 0x1]
  008d:0030  MOV AL,0x2e
  008d:0032  CLD
  008d:0033  MOV DX,CX
  008d:0035  JCXZ 0x008d:003d
  008d:0037  SCASB.REPNE ES:DI
  008d:0039  JNZ 0x008d:0033
  008d:003b  SUB DX,CX
  008d:003d  DEC DX
  008d:003e  MOV byte ptr [0x0],DL
  008d:0042  CMP DL,0xff
  008d:0045  JNZ 0x008d:0050
  008d:0047  LES BX,[BP + 0xa]
  008d:004a  MOV AL,byte ptr ES:[BX]
  008d:004d  MOV [0x0],AL
  008d:0050  MOV CX,0x13
  008d:0053  MOV AX,word ptr [BP + 0x4]
  008d:0056  SUB CX,AX
  008d:0058  MOV DL,byte ptr [0x0]
  008d:005c  MOV DH,0x0
  008d:005e  CMP CX,DX
  008d:0060  JNC 0x008d:0066
  008d:0062  MOV byte ptr [0x0],CL
  008d:0066  LES BX,[BP + 0xa]
  008d:0069  MOV AL,[0x0]
  008d:006c  MOV AH,0x0
  008d:006e  MOV SI,AX
  008d:0070  LEA DI,[BX + SI + 0x1]
  008d:0073  PUSH ES
  008d:0074  LES SI,[BP + 0x6]
  008d:0077  MOV CX,word ptr [BP + 0x4]
  008d:007a  PUSH DS
  008d:007b  PUSH ES
  008d:007c  MOV ES,word ptr [BP + -0x2]
  008d:007f  POP DS
  008d:0080  CLD
  008d:0081  MOVSB.REP ES:DI,SI
  008d:0083  POP DS
  008d:0084  POP CX
  008d:0085  MOV AL,[0x0]
  008d:0088  MOV AH,0x0
  008d:008a  ADD AX,word ptr [BP + 0x4]
  008d:008d  LES BX,[BP + 0xa]
  008d:0090  MOV byte ptr ES:[BX],AL
  008d:0093  POP BP
  008d:0094  RET 0xa

FUN_008d_0097:
  008d:0097  PUSH BP
  008d:0098  MOV BP,SP
  008d:009a  SUB SP,0x32
  008d:009d  LES BX,[BP + 0x1a]
  008d:00a0  LES BX,ES:[BX + 0x1a]
  008d:00a4  MOV word ptr [BP + -0x4],BX
  008d:00a7  MOV word ptr [BP + -0x2],ES
  008d:00aa  LES AX,ES:[BX]
  008d:00ad  MOV word ptr [BP + -0xc],AX
  008d:00b0  MOV word ptr [BP + -0xa],ES
  008d:00b3  LES BX,[BP + 0x16]
  008d:00b6  PUSH ES
  008d:00b7  PUSH BX
  008d:00b8  CALL 0x008d:0002
  008d:00bb  MOV SI,BX
  008d:00bd  LEA DI,[BP + -0x30]
  008d:00c0  MOV CX,0x14
  008d:00c3  PUSH DS
  008d:00c4  PUSH ES
  008d:00c5  PUSH SS
  008d:00c6  POP ES
  008d:00c7  POP DS
  008d:00c8  CLD
  008d:00c9  MOVSB.REP ES:DI,SI
  008d:00cb  POP DS
  008d:00cc  LES BX,[BP + 0x16]
  008d:00cf  PUSH ES
  008d:00d0  PUSH BX
  008d:00d1  CALL 0x008d:0002
  008d:00d4  PUSH ES
  008d:00d5  PUSH BX
  008d:00d6  MOV AX,0x1
  008d:00d9  PUSH DS
  008d:00da  PUSH AX
  008d:00db  MOV AX,0x4
  008d:00de  PUSH AX
  008d:00df  CALL 0x008d:0022
  008d:00e2  LES BX,[BP + -0xc]
  008d:00e5  PUSH ES
  008d:00e6  PUSH BX
  008d:00e7  LES BX,[BP + 0x16]
  008d:00ea  PUSH ES
  008d:00eb  PUSH BX
  008d:00ec  LEA AX,[BP + -0x1c]
  008d:00ef  PUSH SS
  008d:00f0  PUSH AX
  008d:00f1  CALLF 0x01f3:00f3
  008d:00f6  MOV word ptr [BP + -0x32],AX
  008d:00f9  CMP AX,-0x1
  008d:00fc  JLE 0x008d:013a
  008d:00fe  LES BX,[BP + -0xc]
  008d:0101  PUSH ES
  008d:0102  PUSH BX
  008d:0103  LES BX,[BP + 0x16]
  008d:0106  PUSH ES
  008d:0107  PUSH BX
  008d:0108  MOV AX,0x1
  008d:010b  PUSH AX
  008d:010c  LEA AX,[BP + -0x8]
  008d:010f  PUSH SS
  008d:0110  PUSH AX
  008d:0111  CALLF 0x01f3:00bd
  008d:0116  MOV word ptr [BP + -0x32],AX
  008d:0119  CMP AX,-0x1
  008d:011c  JLE 0x008d:0133
  008d:011e  LES BX,[BP + -0xc]
  008d:0121  PUSH ES
  008d:0122  PUSH BX
  008d:0123  PUSH word ptr [BP + -0x6]
  008d:0126  PUSH word ptr [BP + -0x8]
  008d:0129  CALLF 0x01f3:002d
  008d:012e  MOV word ptr [BP + -0x32],AX
  008d:0131  JMP 0x008d:013f
  008d:0133  MOV word ptr [BP + -0x32],0xfdb3
  008d:0138  JMP 0x008d:013f
  008d:013a  MOV word ptr [BP + -0x32],0x2
  008d:013f  LES BX,[BP + 0x16]
  008d:0142  PUSH ES
  008d:0143  PUSH BX
  008d:0144  CALL 0x008d:0002
  008d:0147  MOV DI,BX
  008d:0149  LEA SI,[BP + -0x30]
  008d:014c  MOV CX,0x14
  008d:014f  PUSH DS
  008d:0150  PUSH SS
  008d:0151  POP DS
  008d:0152  CLD
  008d:0153  MOVSB.REP ES:DI,SI
  008d:0155  POP DS
  008d:0156  CMP word ptr [BP + -0x32],-0x1
  008d:015a  JLE 0x008d:017d
  008d:015c  LES BX,[BP + 0x12]
  008d:015f  PUSH ES
  008d:0160  PUSH BX
  008d:0161  PUSH word ptr [BP + 0x10]
  008d:0164  PUSH word ptr [BP + 0xe]
  008d:0167  PUSH word ptr [BP + 0xc]
  008d:016a  PUSH word ptr [BP + 0xa]
  008d:016d  PUSH word ptr [BP + 0x8]
  008d:0170  LES BX,[BP + 0x4]
  008d:0173  PUSH ES
  008d:0174  PUSH BX
  008d:0175  CALLF 0x01f1:00ab
  008d:017a  MOV word ptr [BP + -0x32],AX
  008d:017d  MOV AX,word ptr [BP + -0x32]
  008d:0180  CMP AX,-0x1
  008d:0183  JG 0x008d:018f
  008d:0185  CMP AX,0xfdb3
  008d:0188  JZ 0x008d:018f
  008d:018a  MOV word ptr [BP + -0x32],0xfee0
  008d:018f  MOV AX,word ptr [BP + -0x32]
  008d:0192  MOV SP,BP
  008d:0194  POP BP
  008d:0195  RET 0x1a

DESTOR_20_MAY_84_0198:
  008d:0198  PUSH DS
  008d:0199  MOV DS,word ptr CS:[0x0]
  008d:019e  PUSH BP
  008d:019f  MOV BP,SP
  008d:01a1  SUB SP,0x26
  008d:01a4  LES BX,[BP + 0xc]
  008d:01a7  LES AX,ES:[BX + 0x2]
  008d:01ab  MOV word ptr [BP + -0x8],AX
  008d:01ae  MOV word ptr [BP + -0x6],ES
  008d:01b1  LES BX,[BP + 0xc]
  008d:01b4  LES BX,ES:[BX + 0x1a]
  008d:01b8  MOV word ptr [BP + -0x4],BX
  008d:01bb  MOV word ptr [BP + -0x2],ES
  008d:01be  LES AX,ES:[BX]
  008d:01c1  MOV word ptr [BP + -0x14],AX
  008d:01c4  MOV word ptr [BP + -0x12],ES
  008d:01c7  LES BX,[BP + -0x8]
  008d:01ca  LES AX,ES:[BX + 0x6e]
  008d:01ce  MOV word ptr [BP + -0xc],AX
  008d:01d1  MOV word ptr [BP + -0xa],ES
  008d:01d4  LES BX,[BP + -0x4]
  008d:01d7  MOV AX,word ptr ES:[BX + 0x4]
  008d:01db  MOV DX,word ptr ES:[BX + 0x6]
  008d:01df  OR DX,AX
  008d:01e1  JZ 0x008d:01fb
  008d:01e3  LES BX,[BP + -0x14]
  008d:01e6  PUSH ES
  008d:01e7  PUSH BX
  008d:01e8  LES BX,[BP + -0x4]
  008d:01eb  PUSH word ptr ES:[BX + 0x6]
  008d:01ef  PUSH word ptr ES:[BX + 0x4]
  008d:01f3  CALLF 0x01f3:002d
  008d:01f8  MOV word ptr [BP + -0x26],AX
  008d:01fb  LES BX,[BP + -0x4]
  008d:01fe  MOV AX,0x0
  008d:0201  MOV word ptr ES:[BX + 0x4],AX
  008d:0205  MOV word ptr ES:[BX + 0x6],AX
  008d:0209  LES BX,[BP + 0xc]
  008d:020c  PUSH ES
  008d:020d  PUSH BX
  008d:020e  CALLF 0x000b:060e
  008d:0213  MOV word ptr [BP + -0x26],AX
  008d:0216  CMP AX,-0x1
  008d:0219  JLE 0x008d:0247
  008d:021b  MOV AX,0x0
  008d:021e  MOV DX,AX
  008d:0220  MOV word ptr [BP + -0x10],AX
  008d:0223  MOV word ptr [BP + -0xe],DX
  008d:0226  LES BX,[BP + -0xc]
  008d:0229  LES BX,ES:[BX + 0x10]
  008d:022d  PUSH ES
  008d:022e  PUSH BX
  008d:022f  PUSH word ptr [BP + 0x8]
  008d:0232  MOV AL,0x1
  008d:0234  PUSH AX
  008d:0235  LEA AX,[BP + -0x10]
  008d:0238  PUSH SS
  008d:0239  PUSH AX
  008d:023a  CALLF 0x01f1:0009
  008d:023f  CMP AX,-0x1
  008d:0242  JG 0x008d:024a
  008d:0244  MOV AX,0xfedf
  008d:0247  JMP 0x008d:0387
  008d:024a  LES BX,[BP + -0x14]
  008d:024d  PUSH ES
  008d:024e  PUSH BX
  008d:024f  LES BX,[BP + -0x10]
  008d:0252  PUSH ES
  008d:0253  PUSH BX
  008d:0254  LEA AX,[BP + -0x24]
  008d:0257  PUSH SS
  008d:0258  PUSH AX
  008d:0259  CALLF 0x01f3:00f3
  008d:025e  MOV word ptr [BP + -0x26],AX
  008d:0261  MOV CX,0xffff
  008d:0264  CMP AX,CX
  008d:0266  JLE 0x008d:02bf
  008d:0268  MOV AX,word ptr [BP + -0x16]
  008d:026b  OR AX,word ptr [BP + -0x18]
  008d:026e  JZ 0x008d:029c
  008d:0270  LES BX,[BP + 0xc]
  008d:0273  PUSH ES
  008d:0274  PUSH BX
  008d:0275  LES BX,[BP + -0x10]
  008d:0278  PUSH ES
  008d:0279  PUSH BX
  008d:027a  LES BX,[BP + -0xc]
  008d:027d  PUSH ES
  008d:027e  PUSH BX
  008d:027f  PUSH word ptr [BP + 0x8]
  008d:0282  MOV AL,0x1
  008d:0284  PUSH AX
  008d:0285  PUSH CX
  008d:0286  PUSH word ptr [BP + 0xa]
  008d:0289  PUSH word ptr [BP + -0x22]
  008d:028c  LES BX,[BP + -0x4]
  008d:028f  LEA AX,[BX + 0x4]
  008d:0292  PUSH ES
  008d:0293  PUSH AX
  008d:0294  CALL 0x008d:0097
  008d:0297  MOV word ptr [BP + -0x26],AX
  008d:029a  JMP 0x008d:030a
  008d:029c  LES BX,[BP + -0x14]
  008d:029f  PUSH ES
  008d:02a0  PUSH BX
  008d:02a1  LES BX,[BP + -0x10]
  008d:02a4  PUSH ES
  008d:02a5  PUSH BX
  008d:02a6  MOV AX,0x1
  008d:02a9  PUSH AX
  008d:02aa  LES BX,[BP + -0x4]
  008d:02ad  LEA AX,[BX + 0x4]
  008d:02b0  PUSH ES
  008d:02b1  PUSH AX
  008d:02b2  CALLF 0x01f3:00bd
  008d:02b7  MOV word ptr [BP + -0x26],AX
  008d:02ba  CMP AX,-0x1
  008d:02bd  JMP 0x008d:0303
  008d:02bf  LES BX,[BP + -0x14]
  008d:02c2  PUSH ES
  008d:02c3  PUSH BX
  008d:02c4  LES BX,[BP + -0x10]
  008d:02c7  PUSH ES
  008d:02c8  PUSH BX
  008d:02c9  MOV AX,0xffff
  008d:02cc  PUSH AX
  008d:02cd  PUSH word ptr [BP + 0xa]
  008d:02d0  MOV AX,0xeee
  008d:02d3  PUSH AX
  008d:02d4  CALLF 0x01f3:00ab
  008d:02d9  MOV word ptr [BP + -0x26],AX
  008d:02dc  CMP AX,-0x1
  008d:02df  JLE 0x008d:02ff
  008d:02e1  LES BX,[BP + -0x14]
  008d:02e4  PUSH ES
  008d:02e5  PUSH BX
  008d:02e6  LES BX,[BP + -0x10]
  008d:02e9  PUSH ES
  008d:02ea  PUSH BX
  008d:02eb  MOV AX,0x1
  008d:02ee  PUSH AX
  008d:02ef  LES BX,[BP + -0x4]
  008d:02f2  LEA AX,[BX + 0x4]
  008d:02f5  PUSH ES
  008d:02f6  PUSH AX
  008d:02f7  CALLF 0x01f3:00bd
  008d:02fc  MOV word ptr [BP + -0x26],AX
  008d:02ff  CMP word ptr [BP + -0x26],-0x1
  008d:0303  JG 0x008d:030a
  008d:0305  MOV word ptr [BP + -0x26],0xfee0
  008d:030a  LES AX,[BP + -0x10]
  008d:030d  MOV DI,ES
  008d:030f  OR DI,AX
  008d:0311  JZ 0x008d:0324
  008d:0313  PUSH ES
  008d:0314  PUSH AX
  008d:0315  CALLF 0x01fa:0090
  008d:031a  CMP AX,-0x1
  008d:031d  JG 0x008d:0324
  008d:031f  MOV word ptr [BP + -0x26],0xfeca
  008d:0324  CMP word ptr [BP + -0x26],-0x1
  008d:0328  JLE 0x008d:0337
  008d:032a  LES BX,[BP + 0xc]
  008d:032d  PUSH ES
  008d:032e  PUSH BX
  008d:032f  CALLF 0x018c:1007
  008d:0334  MOV word ptr [BP + -0x26],AX
  008d:0337  LES BX,[BP + 0xc]
  008d:033a  LES BX,ES:[BX + 0x1a]
  008d:033e  MOV word ptr [BP + -0x4],BX
  008d:0341  MOV word ptr [BP + -0x2],ES
  008d:0344  MOV AX,word ptr ES:[BX + 0x4]
  008d:0348  MOV DX,word ptr ES:[BX + 0x6]
  008d:034c  OR DX,AX
  008d:034e  JZ 0x008d:0376
  008d:0350  LES BX,[BP + -0x14]
  008d:0353  PUSH ES
  008d:0354  PUSH BX
  008d:0355  LES BX,[BP + -0x4]
  008d:0358  PUSH word ptr ES:[BX + 0x6]
  008d:035c  PUSH word ptr ES:[BX + 0x4]
  008d:0360  CALLF 0x01f3:002d
  008d:0365  MOV CX,0xffff
  008d:0368  CMP AX,CX
  008d:036a  JG 0x008d:0376
  008d:036c  CMP word ptr [BP + -0x26],CX
  008d:036f  JLE 0x008d:0376
  008d:0371  MOV word ptr [BP + -0x26],0xfee3
  008d:0376  LES BX,[BP + -0x4]
  008d:0379  MOV AX,0x0
  008d:037c  MOV word ptr ES:[BX + 0x4],AX
  008d:0380  MOV word ptr ES:[BX + 0x6],AX
  008d:0384  MOV AX,word ptr [BP + -0x26]
  008d:0387  MOV SP,BP
  008d:0389  POP BP
  008d:038a  POP DS
  008d:038b  RETF 0x8
