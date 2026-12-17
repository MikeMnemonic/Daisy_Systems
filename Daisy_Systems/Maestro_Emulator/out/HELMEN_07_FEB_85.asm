
HELMEN_07_FEB_85_0002:
  00f2:0002  PUSH DS
  00f2:0003  MOV DS,word ptr CS:[0x0]
  00f2:0008  PUSH BP
  00f2:0009  MOV BP,SP
  00f2:000b  LES BX,[BP + 0xa]
  00f2:000e  LES AX,ES:[BX + 0x1b5]
  00f2:0013  MOV [0x0],AX
  00f2:0016  MOV word ptr [0x2],ES
  00f2:001a  MOV DI,ES
  00f2:001c  OR DI,AX
  00f2:001e  JNZ 0x00f2:0023
  00f2:0020  JMP 0x00f2:00c3
  00f2:0023  LES BX,[0x0]
  00f2:0027  LES BX,ES:[BX]
  00f2:002a  PUSH ES
  00f2:002b  PUSH BX
  00f2:002c  LES BX,[0x0]
  00f2:0030  MOV AX,word ptr ES:[BX + 0x6]
  00f2:0034  MOV CX,0x3
  00f2:0037  MUL CX
  00f2:0039  PUSH AX
  00f2:003a  CALLF 0x01e2:0002
  00f2:003f  MOV word ptr [0x4],BX
  00f2:0043  MOV word ptr [0x6],ES
  00f2:0047  MOV AL,byte ptr [BP + 0x8]
  00f2:004a  RCR AL,0x1
  00f2:004c  JNC 0x00f2:0073
  00f2:004e  PUSH ES
  00f2:004f  LES SI,[0x0]
  00f2:0053  MOV CX,word ptr ES:[SI + 0x6]
  00f2:0057  MOV DI,BX
  00f2:0059  MOV AL,0x0
  00f2:005b  POP ES
  00f2:005c  CLD
  00f2:005d  STOSB.REP ES:DI
  00f2:005f  MOV SI,0x221
  00f2:0062  LES DI,[0x4]
  00f2:0066  MOV CX,0x1d
  00f2:0069  CLD
  00f2:006a  MOVSB.REP ES:DI,SI
  00f2:006c  MOV byte ptr [0x11e],0x2
  00f2:0071  JMP 0x00f2:0089
  00f2:0073  LES BX,[0x0]
  00f2:0077  MOV CX,word ptr ES:[BX + 0x4]
  00f2:007b  MOV AL,0x20
  00f2:007d  LES DI,[0x4]
  00f2:0081  CLD
  00f2:0082  STOSB.REP ES:DI
  00f2:0084  MOV byte ptr [0x11e],0x1
  00f2:0089  LES BX,[BP + 0xa]
  00f2:008c  LES BX,ES:[BX + 0xa0]
  00f2:0091  PUSH ES
  00f2:0092  PUSH BX
  00f2:0093  MOV AL,0x0
  00f2:0095  PUSH AX
  00f2:0096  PUSH AX
  00f2:0097  MOV AX,0x3
  00f2:009a  PUSH AX
  00f2:009b  MOV AL,[0x11e]
  00f2:009e  MOV AH,0x0
  00f2:00a0  PUSH AX
  00f2:00a1  PUSH AX
  00f2:00a2  PUSH AX
  00f2:00a3  CALLF 0x01f5:0048
  00f2:00a8  MOV [0x8],AX
  00f2:00ab  MOV AL,byte ptr [BP + 0x8]
  00f2:00ae  RCR AL,0x1
  00f2:00b0  JC 0x00f2:00c3
  00f2:00b2  LES BX,[0x0]
  00f2:00b6  MOV CX,word ptr ES:[BX + 0x6]
  00f2:00ba  MOV AL,0x0
  00f2:00bc  LES DI,[0x4]
  00f2:00c0  CLD
  00f2:00c1  STOSB.REP ES:DI
  00f2:00c3  POP BP
  00f2:00c4  POP DS
  00f2:00c5  RETF 0x6

FUN_00f2_00c8:
  00f2:00c8  PUSH BP
  00f2:00c9  MOV BP,SP
  00f2:00cb  LES AX,[BP + 0x6]
  00f2:00ce  MOV [0xa],AX
  00f2:00d1  MOV word ptr [0xc],ES
  00f2:00d5  MOV CX,word ptr [BP + 0x4]
  00f2:00d8  SUB CX,0x2
  00f2:00db  MOV word ptr [0xe],CX
  00f2:00df  MOV DI,AX
  00f2:00e1  MOV SI,0x1c2
  00f2:00e4  MOV CX,0x1f
  00f2:00e7  CLD
  00f2:00e8  MOVSB.REP ES:DI,SI
  00f2:00ea  LES BX,[0xa]
  00f2:00ee  MOV SI,word ptr [0xe]
  00f2:00f2  LEA AX,[BX + SI]
  00f2:00f4  MOV [0x10],AX
  00f2:00f7  MOV word ptr [0x12],ES
  00f2:00fb  MOV BX,AX
  00f2:00fd  MOV word ptr ES:[BX],0x3ef
  00f2:0102  MOV SI,word ptr [BP + 0x4]
  00f2:0105  LES BX,[0xa]
  00f2:0109  LEA AX,[BX + SI]
  00f2:010b  MOV [0xa],AX
  00f2:010e  MOV word ptr [0xc],ES
  00f2:0112  MOV DI,AX
  00f2:0114  MOV SI,0x1e1
  00f2:0117  MOV CX,0x20
  00f2:011a  CLD
  00f2:011b  MOVSB.REP ES:DI,SI
  00f2:011d  LES BX,[0xa]
  00f2:0121  MOV SI,word ptr [0xe]
  00f2:0125  LEA AX,[BX + SI]
  00f2:0127  MOV [0x10],AX
  00f2:012a  MOV word ptr [0x12],ES
  00f2:012e  MOV BX,AX
  00f2:0130  MOV word ptr ES:[BX],0x3f0
  00f2:0135  MOV SI,word ptr [BP + 0x4]
  00f2:0138  LES BX,[0xa]
  00f2:013c  LEA AX,[BX + SI]
  00f2:013e  MOV [0xa],AX
  00f2:0141  MOV word ptr [0xc],ES
  00f2:0145  MOV DI,AX
  00f2:0147  MOV SI,0x1b1
  00f2:014a  MOV CX,0x11
  00f2:014d  CLD
  00f2:014e  MOVSB.REP ES:DI,SI
  00f2:0150  LES BX,[0xa]
  00f2:0154  MOV SI,word ptr [0xe]
  00f2:0158  LEA AX,[BX + SI]
  00f2:015a  MOV [0x10],AX
  00f2:015d  MOV word ptr [0x12],ES
  00f2:0161  MOV BX,AX
  00f2:0163  MOV word ptr ES:[BX],0x3ee
  00f2:0168  MOV SI,word ptr [BP + 0x4]
  00f2:016b  LES BX,[0xa]
  00f2:016f  LEA BX,[BX + SI]
  00f2:0171  MOV word ptr [0xa],BX
  00f2:0175  MOV word ptr [0xc],ES
  00f2:0179  LEA AX,[BX + SI]
  00f2:017b  MOV [0xa],AX
  00f2:017e  MOV word ptr [0xc],ES
  00f2:0182  MOV DI,AX
  00f2:0184  MOV SI,0x201
  00f2:0187  MOV CX,0x20
  00f2:018a  CLD
  00f2:018b  MOVSB.REP ES:DI,SI
  00f2:018d  LES BX,[0xa]
  00f2:0191  MOV SI,word ptr [0xe]
  00f2:0195  LEA BX,[BX + SI]
  00f2:0197  MOV word ptr [0x10],BX
  00f2:019b  MOV word ptr [0x12],ES
  00f2:019f  MOV word ptr ES:[BX],0x3ed
  00f2:01a4  POP BP
  00f2:01a5  RET 0x6

HELMEN_07_FEB_85_01a8:
  00f2:01a8  PUSH DS
  00f2:01a9  MOV DS,word ptr CS:[0x0]
  00f2:01ae  PUSH BP
  00f2:01af  MOV BP,SP
  00f2:01b1  MOV word ptr [0x1c],0x0
  00f2:01b7  LES BX,[BP + 0x8]
  00f2:01ba  MOV word ptr ES:[BX],0xffff
  00f2:01bf  MOV AX,word ptr [BP + 0xc]
  00f2:01c2  OR AX,AX
  00f2:01c4  JGE 0x00f2:01f0
  00f2:01c6  LES BX,[BP + 0x16]
  00f2:01c9  PUSH ES
  00f2:01ca  PUSH BX
  00f2:01cb  MOV CX,0x14
  00f2:01ce  PUSH DS
  00f2:01cf  PUSH CX
  00f2:01d0  NEG AX
  00f2:01d2  DEC AX
  00f2:01d3  PUSH AX
  00f2:01d4  CALLF 0x00ee:04f6
  00f2:01d9  LES BX,[BP + 0x16]
  00f2:01dc  PUSH ES
  00f2:01dd  PUSH BX
  00f2:01de  MOV AX,0x18
  00f2:01e1  PUSH DS
  00f2:01e2  PUSH AX
  00f2:01e3  MOV AX,word ptr [BP + 0xc]
  00f2:01e6  NEG AX
  00f2:01e8  PUSH AX
  00f2:01e9  CALLF 0x00ee:04f6
  00f2:01ee  JMP 0x00f2:0216
  00f2:01f0  LES BX,[BP + 0x16]
  00f2:01f3  PUSH ES
  00f2:01f4  PUSH BX
  00f2:01f5  MOV AX,0x14
  00f2:01f8  PUSH DS
  00f2:01f9  PUSH AX
  00f2:01fa  PUSH word ptr [BP + 0xc]
  00f2:01fd  CALLF 0x00ee:048d
  00f2:0202  LES BX,[BP + 0x16]
  00f2:0205  PUSH ES
  00f2:0206  PUSH BX
  00f2:0207  MOV AX,0x18
  00f2:020a  PUSH DS
  00f2:020b  PUSH AX
  00f2:020c  MOV AX,word ptr [BP + 0xc]
  00f2:020f  DEC AX
  00f2:0210  PUSH AX
  00f2:0211  CALLF 0x00ee:048d
  00f2:0216  MOV AX,[0x16]
  00f2:0219  OR AX,word ptr [0x14]
  00f2:021d  JZ 0x00f2:025f
  00f2:021f  MOV AX,[0x1a]
  00f2:0222  OR AX,word ptr [0x18]
  00f2:0226  JNZ 0x00f2:0272
  00f2:0228  LES BX,[BP + 0x16]
  00f2:022b  LEA AX,[BX + 0x7a]
  00f2:022e  MOV [0x22],AX
  00f2:0231  MOV word ptr [0x24],ES
  00f2:0235  LES BX,[BP + 0x16]
  00f2:0238  MOV AX,word ptr ES:[BX + 0x8e]
  00f2:023d  MOV [0x1c],AX
  00f2:0240  MOV CX,0x9
  00f2:0243  CMP AX,CX
  00f2:0245  JNZ 0x00f2:026a
  00f2:0247  MOV SI,0x247
  00f2:024a  LES DI,[0x22]
  00f2:024e  CLD
  00f2:024f  MOV DX,CX
  00f2:0251  JCXZ 0x00f2:0259
  00f2:0253  CMPSB.REPE ES:DI,SI
  00f2:0255  JZ 0x00f2:024f
  00f2:0257  SUB DX,CX
  00f2:0259  DEC DX
  00f2:025a  CMP DX,-0x1
  00f2:025d  JNZ 0x00f2:026a
  00f2:025f  LES BX,[BP + 0xe]
  00f2:0262  MOV word ptr ES:[BX],0x0
  00f2:0267  JMP 0x00f2:0315
  00f2:026a  LES DI,[0x22]
  00f2:026e  MOV AL,0x2e
  00f2:0270  JMP 0x00f2:02cb
  00f2:0272  LES BX,[0x18]
  00f2:0276  LES AX,ES:[BX + 0xa]
  00f2:027a  MOV [0x1e],AX
  00f2:027d  MOV word ptr [0x20],ES
  00f2:0281  PUSH ES
  00f2:0282  PUSH AX
  00f2:0283  LES BX,[0x14]
  00f2:0287  PUSH word ptr ES:[BX + 0x4]
  00f2:028b  CALLF 0x00f2:130b
  00f2:0290  LES BX,[BP + 0x8]
  00f2:0293  MOV word ptr ES:[BX],AX
  00f2:0296  CMP AX,-0x1
  00f2:0299  JZ 0x00f2:0315
  00f2:029b  LES BX,[0x1e]
  00f2:029f  MOV AX,word ptr ES:[BX + 0x4]
  00f2:02a3  MOV [0x1c],AX
  00f2:02a6  LES BX,ES:[BX]
  00f2:02a9  PUSH ES
  00f2:02aa  PUSH BX
  00f2:02ab  LES BX,[BP + 0x8]
  00f2:02ae  MOV AX,word ptr ES:[BX]
  00f2:02b1  LES BX,[0x1e]
  00f2:02b5  MUL word ptr ES:[BX + 0x6]
  00f2:02b9  PUSH AX
  00f2:02ba  CALLF 0x01e2:0002
  00f2:02bf  MOV word ptr [0x22],BX
  00f2:02c3  MOV word ptr [0x24],ES
  00f2:02c7  MOV DI,BX
  00f2:02c9  MOV AL,0x0
  00f2:02cb  MOV CX,word ptr [0x1c]
  00f2:02cf  CLD
  00f2:02d0  MOV DX,CX
  00f2:02d2  JCXZ 0x00f2:02da
  00f2:02d4  SCASB.REPNE ES:DI
  00f2:02d6  JNZ 0x00f2:02d0
  00f2:02d8  SUB DX,CX
  00f2:02da  DEC DX
  00f2:02db  MOV word ptr [0x26],DX
  00f2:02df  CMP DX,-0x1
  00f2:02e2  JZ 0x00f2:02e8
  00f2:02e4  MOV word ptr [0x1c],DX
  00f2:02e8  LES BX,[BP + 0xe]
  00f2:02eb  MOV AX,word ptr ES:[BX]
  00f2:02ee  CMP AX,word ptr [0x1c]
  00f2:02f2  JNC 0x00f2:02f7
  00f2:02f4  MOV [0x1c],AX
  00f2:02f7  LES SI,[0x22]
  00f2:02fb  PUSH ES
  00f2:02fc  LES DI,[BP + 0x12]
  00f2:02ff  MOV CX,word ptr [0x1c]
  00f2:0303  PUSH DS
  00f2:0304  MOV DS,word ptr [BP + -0x2]
  00f2:0307  CLD
  00f2:0308  MOVSB.REP ES:DI,SI
  00f2:030a  POP DS
  00f2:030b  POP CX
  00f2:030c  MOV AX,[0x1c]
  00f2:030f  LES BX,[BP + 0xe]
  00f2:0312  MOV word ptr ES:[BX],AX
  00f2:0315  POP BP
  00f2:0316  POP DS
  00f2:0317  RETF 0x12

FUN_00f2_031a:
  00f2:031a  PUSH BP
  00f2:031b  MOV BP,SP
  00f2:031d  MOV AX,0x11
  00f2:0320  MOV [0x50],AX
  00f2:0323  MOV CX,0x1f
  00f2:0326  CMP AX,CX
  00f2:0328  JNC 0x00f2:032e
  00f2:032a  MOV word ptr [0x50],CX
  00f2:032e  MOV AX,0x20
  00f2:0331  CMP word ptr [0x50],AX
  00f2:0335  JNC 0x00f2:033a
  00f2:0337  MOV [0x50],AX
  00f2:033a  MOV AX,0x20
  00f2:033d  CMP word ptr [0x50],AX
  00f2:0341  JNC 0x00f2:0346
  00f2:0343  MOV [0x50],AX
  00f2:0346  MOV AX,0x0
  00f2:0349  MOV DX,AX
  00f2:034b  LES BX,[BP + 0x4]
  00f2:034e  MOV word ptr ES:[BX],AX
  00f2:0351  MOV word ptr ES:[BX + 0x2],DX
  00f2:0355  MOV word ptr [0x36],0x5
  00f2:035b  MOV AX,[0x50]
  00f2:035e  MOV [0x32],AX
  00f2:0361  LES BX,[BP + 0x8]
  00f2:0364  LEA AX,[BX + 0xb0]
  00f2:0368  MOV [0x38],AX
  00f2:036b  MOV word ptr [0x3a],ES
  00f2:036f  MOV word ptr [0x52],0x0
  00f2:0375  LES BX,[BP + 0x8]
  00f2:0378  MOV AX,[0x52]
  00f2:037b  CMP word ptr ES:[BX + 0x9e],AX
  00f2:0380  JL 0x00f2:03ba
  00f2:0382  MOV word ptr [0x4a],0x78
  00f2:0388  PUSH ES
  00f2:0389  PUSH BX
  00f2:038a  LES BX,[0x38]
  00f2:038e  PUSH ES
  00f2:038f  PUSH BX
  00f2:0390  MOV CX,0x4a
  00f2:0393  PUSH DS
  00f2:0394  PUSH CX
  00f2:0395  PUSH AX
  00f2:0396  MOV AX,0x46
  00f2:0399  PUSH DS
  00f2:039a  PUSH AX
  00f2:039b  CALLF 0x00f2:01a8
  00f2:03a0  MOV AX,[0x4a]
  00f2:03a3  OR AX,AX
  00f2:03a5  JZ 0x00f2:03b4
  00f2:03a7  INC word ptr [0x36]
  00f2:03ab  CMP word ptr [0x32],AX
  00f2:03af  JNC 0x00f2:03b4
  00f2:03b1  MOV [0x32],AX
  00f2:03b4  INC word ptr [0x52]
  00f2:03b8  JMP 0x00f2:0375
  00f2:03ba  MOV AX,[0x32]
  00f2:03bd  INC AX
  00f2:03be  MOV [0x32],AX
  00f2:03c1  ADD AX,0x4
  00f2:03c4  MOV [0x34],AX
  00f2:03c7  MUL word ptr [0x36]
  00f2:03cb  ADD AX,0xe
  00f2:03ce  MOV DX,0x0
  00f2:03d1  MOV [0x2e],AX
  00f2:03d4  MOV word ptr [0x30],DX
  00f2:03d8  MOV CX,0x2a
  00f2:03db  PUSH DS
  00f2:03dc  PUSH CX
  00f2:03dd  PUSH DX
  00f2:03de  PUSH AX
  00f2:03df  MOV AX,0x0
  00f2:03e2  PUSH AX
  00f2:03e3  CALLF 0x01fa:0087
  00f2:03e8  CMP AX,-0x1
  00f2:03eb  JG 0x00f2:03f0
  00f2:03ed  JMP 0x00f2:05cb
  00f2:03f0  MOV AX,0x0
  00f2:03f3  LES DI,[0x2a]
  00f2:03f7  MOV CX,word ptr [0x2e]
  00f2:03fb  CLD
  00f2:03fc  STOSB.REP ES:DI
  00f2:03fe  LES BX,[0x2a]
  00f2:0402  PUSH ES
  00f2:0403  PUSH BX
  00f2:0404  MOV AX,0xe
  00f2:0407  PUSH AX
  00f2:0408  CALLF 0x01e2:0002
  00f2:040d  PUSH ES
  00f2:040e  LES SI,[0x2a]
  00f2:0412  MOV word ptr ES:[SI],BX
  00f2:0415  POP DX
  00f2:0416  MOV word ptr ES:[SI + 0x2],DX
  00f2:041a  MOV AX,[0x32]
  00f2:041d  MOV word ptr ES:[SI + 0x4],AX
  00f2:0421  MOV AX,[0x34]
  00f2:0424  MOV word ptr ES:[SI + 0x6],AX
  00f2:0428  MOV CX,0x0
  00f2:042b  MOV word ptr ES:[SI + 0x8],CX
  00f2:042f  MOV AX,[0x36]
  00f2:0432  MOV word ptr ES:[SI + 0xa],AX
  00f2:0436  MOV word ptr ES:[SI + 0xc],CX
  00f2:043a  PUSH DX
  00f2:043b  PUSH BX
  00f2:043c  PUSH word ptr [0x34]
  00f2:0440  CALL 0x00f2:00c8
  00f2:0443  MOV CX,0x5
  00f2:0446  LES BX,[0x2a]
  00f2:044a  MOV word ptr ES:[BX + 0x8],CX
  00f2:044e  LES BX,ES:[BX]
  00f2:0451  PUSH ES
  00f2:0452  PUSH BX
  00f2:0453  MOV AX,[0x34]
  00f2:0456  MUL CX
  00f2:0458  PUSH AX
  00f2:0459  CALLF 0x01e2:0002
  00f2:045e  MOV word ptr [0x38],BX
  00f2:0462  MOV word ptr [0x3a],ES
  00f2:0466  MOV word ptr [0x52],0x0
  00f2:046c  LES BX,[BP + 0x8]
  00f2:046f  MOV AX,[0x52]
  00f2:0472  CMP word ptr ES:[BX + 0x9e],AX
  00f2:0477  JL 0x00f2:04e6
  00f2:0479  MOV CX,word ptr [0x34]
  00f2:047d  MOV word ptr [0x4a],CX
  00f2:0481  PUSH ES
  00f2:0482  PUSH BX
  00f2:0483  LES BX,[0x38]
  00f2:0487  PUSH ES
  00f2:0488  PUSH BX
  00f2:0489  MOV CX,0x4a
  00f2:048c  PUSH DS
  00f2:048d  PUSH CX
  00f2:048e  PUSH AX
  00f2:048f  MOV AX,0x46
  00f2:0492  PUSH DS
  00f2:0493  PUSH AX
  00f2:0494  CALLF 0x00f2:01a8
  00f2:0499  CMP word ptr [0x4a],0x0
  00f2:049e  JZ 0x00f2:04e0
  00f2:04a0  MOV SI,word ptr [0x34]
  00f2:04a4  SUB SI,0x2
  00f2:04a7  LES BX,[0x38]
  00f2:04ab  LEA AX,[BX + SI]
  00f2:04ad  MOV [0x42],AX
  00f2:04b0  MOV word ptr [0x44],ES
  00f2:04b4  LES BX,[BP + 0x8]
  00f2:04b7  MOV AX,word ptr ES:[BX + 0x9e]
  00f2:04bc  SUB AX,word ptr [0x52]
  00f2:04c0  LES BX,[0x42]
  00f2:04c4  MOV word ptr ES:[BX],AX
  00f2:04c7  LES BX,[0x38]
  00f2:04cb  MOV SI,word ptr [0x34]
  00f2:04cf  LEA AX,[BX + SI]
  00f2:04d1  MOV [0x38],AX
  00f2:04d4  MOV word ptr [0x3a],ES
  00f2:04d8  LES BX,[0x2a]
  00f2:04dc  INC word ptr ES:[BX + 0x8]
  00f2:04e0  INC word ptr [0x52]
  00f2:04e4  JMP 0x00f2:046c
  00f2:04e6  LES BX,[BP + 0x8]
  00f2:04e9  LES AX,ES:[BX + 0x1b5]
  00f2:04ee  MOV [0x4c],AX
  00f2:04f1  MOV word ptr [0x4e],ES
  00f2:04f5  MOV DI,ES
  00f2:04f7  OR DI,AX
  00f2:04f9  JNZ 0x00f2:04fe
  00f2:04fb  JMP 0x00f2:05bb
  00f2:04fe  MOV BX,AX
  00f2:0500  MOV CX,word ptr ES:[BX + 0x4]
  00f2:0504  CMP CX,word ptr [0x32]
  00f2:0508  JNZ 0x00f2:0518
  00f2:050a  PUSH ES
  00f2:050b  LES SI,[0x2a]
  00f2:050f  MOV CX,word ptr ES:[SI + 0x8]
  00f2:0513  POP ES
  00f2:0514  CMP CX,word ptr ES:[BX + 0x8]
  00f2:0518  JZ 0x00f2:051d
  00f2:051a  JMP 0x00f2:05bb
  00f2:051d  MOV CX,0x0
  00f2:0520  MOV word ptr [0x48],CX
  00f2:0524  LES AX,ES:[BX]
  00f2:0527  MOV [0x3c],AX
  00f2:052a  MOV word ptr [0x3e],ES
  00f2:052e  LES BX,[0x2a]
  00f2:0532  LES AX,ES:[BX]
  00f2:0535  MOV [0x38],AX
  00f2:0538  MOV word ptr [0x3a],ES
  00f2:053c  MOV byte ptr [0x11f],CL
  00f2:0540  LES BX,[0x2a]
  00f2:0544  MOV AX,word ptr ES:[BX + 0x8]
  00f2:0548  CMP AX,word ptr [0x48]
  00f2:054c  JBE 0x00f2:05a4
  00f2:054e  MOV AL,[0x11f]
  00f2:0551  RCR AL,0x1
  00f2:0553  JC 0x00f2:05a4
  00f2:0555  LES SI,[0x38]
  00f2:0559  PUSH ES
  00f2:055a  LES DI,[0x3c]
  00f2:055e  MOV CX,word ptr [0x32]
  00f2:0562  PUSH DS
  00f2:0563  MOV DS,word ptr [BP + -0x2]
  00f2:0566  CLD
  00f2:0567  MOV DX,CX
  00f2:0569  JCXZ 0x00f2:0571
  00f2:056b  CMPSB.REPE ES:DI,SI
  00f2:056d  JZ 0x00f2:0567
  00f2:056f  SUB DX,CX
  00f2:0571  DEC DX
  00f2:0572  POP DS
  00f2:0573  CMP DX,-0x1
  00f2:0576  POP CX
  00f2:0577  JZ 0x00f2:0580
  00f2:0579  MOV byte ptr [0x11f],0xff
  00f2:057e  JMP 0x00f2:0540
  00f2:0580  LES BX,[0x3c]
  00f2:0584  MOV SI,word ptr [0x34]
  00f2:0588  LEA AX,[BX + SI]
  00f2:058a  MOV [0x3c],AX
  00f2:058d  MOV word ptr [0x3e],ES
  00f2:0591  LES BX,[0x38]
  00f2:0595  LEA AX,[BX + SI]
  00f2:0597  MOV [0x38],AX
  00f2:059a  MOV word ptr [0x3a],ES
  00f2:059e  INC word ptr [0x48]
  00f2:05a2  JMP 0x00f2:0540
  00f2:05a4  MOV AL,[0x11f]
  00f2:05a7  RCR AL,0x1
  00f2:05a9  JC 0x00f2:05bb
  00f2:05ab  LES BX,[0x2a]
  00f2:05af  PUSH ES
  00f2:05b0  PUSH BX
  00f2:05b1  CALLF 0x01fa:0090
  00f2:05b6  MOV [0x54],AX
  00f2:05b9  JMP 0x00f2:05cb
  00f2:05bb  LES AX,[0x2a]
  00f2:05bf  PUSH ES
  00f2:05c0  LES BX,[BP + 0x4]
  00f2:05c3  MOV word ptr ES:[BX],AX
  00f2:05c6  POP DX
  00f2:05c7  MOV word ptr ES:[BX + 0x2],DX
  00f2:05cb  POP BP
  00f2:05cc  RET 0x8

HELMEN_07_FEB_85_05cf:
  00f2:05cf  PUSH DS
  00f2:05d0  MOV DS,word ptr CS:[0x0]
  00f2:05d5  PUSH BP
  00f2:05d6  MOV BP,SP
  00f2:05d8  MOV AL,0x0
  00f2:05da  LES BX,[BP + 0x8]
  00f2:05dd  MOV byte ptr ES:[BX + 0x1b4],AL
  00f2:05e2  MOV AH,0x0
  00f2:05e4  MOV [0x62],AX
  00f2:05e7  MOV AX,[0x62]
  00f2:05ea  CMP AX,0x3
  00f2:05ed  JNC 0x00f2:0620
  00f2:05ef  SHL AX,0x1
  00f2:05f1  SHL AX,0x1
  00f2:05f3  MOV SI,AX
  00f2:05f5  MOV AX,0x0
  00f2:05f8  MOV DX,AX
  00f2:05fa  LES BX,[BP + 0x8]
  00f2:05fd  MOV word ptr ES:[BX + SI + 0x1b5],AX
  00f2:0602  MOV word ptr ES:[BX + SI + 0x1b7],DX
  00f2:0607  MOV SI,word ptr [0x62]
  00f2:060b  SHL SI,0x1
  00f2:060d  MOV AX,0xffff
  00f2:0610  MOV word ptr ES:[BX + SI + 0x1c1],AX
  00f2:0615  MOV word ptr ES:[BX + SI + 0x1c7],AX
  00f2:061a  INC word ptr [0x62]
  00f2:061e  JMP 0x00f2:05e7
  00f2:0620  LES BX,[BP + 0x8]
  00f2:0623  MOV AL,byte ptr ES:[BX + 0x1b2]
  00f2:0628  RCR AL,0x1
  00f2:062a  JC 0x00f2:063d
  00f2:062c  LES BX,ES:[BX + 0xa0]
  00f2:0631  PUSH ES
  00f2:0632  PUSH BX
  00f2:0633  CALLF 0x01f5:0000
  00f2:0638  CMP AX,-0x1
  00f2:063b  JLE 0x00f2:06b5
  00f2:063d  MOV AL,0x0
  00f2:063f  MOV DI,0x120
  00f2:0642  MOV CX,0xb
  00f2:0645  PUSH DS
  00f2:0646  POP ES
  00f2:0647  CLD
  00f2:0648  STOSB.REP ES:DI
  00f2:064a  MOV AL,0xff
  00f2:064c  MOV [0x120],AL
  00f2:064f  MOV [0x121],AL
  00f2:0652  MOV AL,0x1
  00f2:0654  MOV [0x122],AL
  00f2:0657  MOV CX,0x250
  00f2:065a  MOV word ptr [0x123],CX
  00f2:065e  MOV word ptr [0x125],DS
  00f2:0662  LES BX,[BP + 0x8]
  00f2:0665  MOV CL,byte ptr ES:[BX + 0x1b3]
  00f2:066a  MOV byte ptr [0x127],CL
  00f2:066e  MOV byte ptr [0x128],0x3
  00f2:0673  MOV CL,byte ptr ES:[BX + 0x1b1]
  00f2:0678  DEC CL
  00f2:067a  MOV byte ptr [0x129],CL
  00f2:067e  MOV byte ptr [0x12a],0x0
  00f2:0683  LES BX,ES:[BX + 0xa0]
  00f2:0688  PUSH ES
  00f2:0689  PUSH BX
  00f2:068a  PUSH AX
  00f2:068b  MOV AX,0x120
  00f2:068e  PUSH DS
  00f2:068f  PUSH AX
  00f2:0690  CALLF 0x01f5:0012
  00f2:0695  CMP AX,-0x1
  00f2:0698  JG 0x00f2:06b8
  00f2:069a  LES BX,[BP + 0x8]
  00f2:069d  MOV AL,byte ptr ES:[BX + 0x1b2]
  00f2:06a2  RCR AL,0x1
  00f2:06a4  JC 0x00f2:06b5
  00f2:06a6  LES BX,ES:[BX + 0xa0]
  00f2:06ab  PUSH ES
  00f2:06ac  PUSH BX
  00f2:06ad  CALLF 0x01f5:0009
  00f2:06b2  MOV [0x64],AX
  00f2:06b5  JMP 0x00f2:0759
  00f2:06b8  LES BX,[BP + 0x8]
  00f2:06bb  MOV byte ptr ES:[BX + 0x1b4],0xff
  00f2:06c1  PUSH ES
  00f2:06c2  PUSH BX
  00f2:06c3  MOV AX,0x5e
  00f2:06c6  PUSH DS
  00f2:06c7  PUSH AX
  00f2:06c8  CALL 0x00f2:031a
  00f2:06cb  LES AX,[0x5e]
  00f2:06cf  PUSH ES
  00f2:06d0  LES BX,[BP + 0x8]
  00f2:06d3  MOV word ptr ES:[BX + 0x1b5],AX
  00f2:06d8  POP DX
  00f2:06d9  MOV word ptr ES:[BX + 0x1b7],DX
  00f2:06de  LES BX,ES:[BX + 0xa0]
  00f2:06e3  PUSH ES
  00f2:06e4  PUSH BX
  00f2:06e5  MOV CL,0x0
  00f2:06e7  PUSH CX
  00f2:06e8  PUSH CX
  00f2:06e9  MOV DI,0x9
  00f2:06ec  PUSH DI
  00f2:06ed  MOV CX,0x23e
  00f2:06f0  PUSH DS
  00f2:06f1  PUSH CX
  00f2:06f2  PUSH DX
  00f2:06f3  PUSH AX
  00f2:06f4  CALLF 0x01f5:001b
  00f2:06f9  MOV [0x64],AX
  00f2:06fc  LES BX,[BP + 0x8]
  00f2:06ff  MOV word ptr ES:[BX + 0x1c1],0xffff
  00f2:0706  PUSH ES
  00f2:0707  PUSH BX
  00f2:0708  MOV AX,0x5a
  00f2:070b  PUSH DS
  00f2:070c  PUSH AX
  00f2:070d  MOV AX,0x0
  00f2:0710  PUSH AX
  00f2:0711  CALLF 0x00ee:04f6
  00f2:0716  LES BX,[0x5a]
  00f2:071a  LES AX,ES:[BX + 0xa]
  00f2:071e  PUSH ES
  00f2:071f  LES BX,[BP + 0x8]
  00f2:0722  MOV word ptr ES:[BX + 0x1b9],AX
  00f2:0727  POP DX
  00f2:0728  MOV word ptr ES:[BX + 0x1bb],DX
  00f2:072d  LES BX,ES:[BX + 0xa0]
  00f2:0732  PUSH ES
  00f2:0733  PUSH BX
  00f2:0734  MOV BL,0x1
  00f2:0736  PUSH BX
  00f2:0737  MOV CL,0x0
  00f2:0739  PUSH CX
  00f2:073a  PUSH CX
  00f2:073b  MOV CX,0x0
  00f2:073e  MOV DI,CX
  00f2:0740  PUSH DI
  00f2:0741  PUSH CX
  00f2:0742  PUSH DX
  00f2:0743  PUSH AX
  00f2:0744  CALLF 0x01f5:001b
  00f2:0749  MOV [0x64],AX
  00f2:074c  LES BX,[BP + 0x8]
  00f2:074f  MOV AX,word ptr ES:[BX + 0x9e]
  00f2:0754  MOV word ptr ES:[BX + 0x1c3],AX
  00f2:0759  MOV AX,0x2
  00f2:075c  POP BP
  00f2:075d  POP DS
  00f2:075e  RETF 0x4

HELMEN_07_FEB_85_0761:
  00f2:0761  PUSH DS
  00f2:0762  MOV DS,word ptr CS:[0x0]
  00f2:0767  PUSH BP
  00f2:0768  MOV BP,SP
  00f2:076a  LES BX,[BP + 0x8]
  00f2:076d  LES BX,ES:[BX + 0xa0]
  00f2:0772  PUSH ES
  00f2:0773  PUSH BX
  00f2:0774  MOV AL,0x0
  00f2:0776  PUSH AX
  00f2:0777  MOV AX,0x0
  00f2:077a  MOV DX,AX
  00f2:077c  PUSH DX
  00f2:077d  PUSH AX
  00f2:077e  CALLF 0x01f5:0012
  00f2:0783  MOV [0x68],AX
  00f2:0786  MOV word ptr [0x66],0x0
  00f2:078c  MOV AX,[0x66]
  00f2:078f  CMP AX,0x2
  00f2:0792  JA 0x00f2:07d2
  00f2:0794  SHL AX,0x1
  00f2:0796  SHL AX,0x1
  00f2:0798  LES BX,[BP + 0x8]
  00f2:079b  MOV SI,AX
  00f2:079d  LES CX,ES:[BX + SI + 0x1b5]
  00f2:07a2  MOV DI,ES
  00f2:07a4  OR DI,CX
  00f2:07a6  JZ 0x00f2:07b2
  00f2:07a8  PUSH ES
  00f2:07a9  PUSH CX
  00f2:07aa  CALLF 0x01fa:0090
  00f2:07af  MOV [0x68],AX
  00f2:07b2  MOV SI,word ptr [0x66]
  00f2:07b6  SHL SI,0x1
  00f2:07b8  SHL SI,0x1
  00f2:07ba  MOV AX,0x0
  00f2:07bd  MOV DX,AX
  00f2:07bf  LES BX,[BP + 0x8]
  00f2:07c2  MOV word ptr ES:[BX + SI + 0x1b5],AX
  00f2:07c7  MOV word ptr ES:[BX + SI + 0x1b7],DX
  00f2:07cc  INC word ptr [0x66]
  00f2:07d0  JNZ 0x00f2:078c
  00f2:07d2  LES BX,[BP + 0x8]
  00f2:07d5  CMP byte ptr ES:[BX + 0x1b2],0xff
  00f2:07db  JZ 0x00f2:07fe
  00f2:07dd  LES BX,[BP + 0x8]
  00f2:07e0  LES BX,ES:[BX + 0xa4]
  00f2:07e5  PUSH ES
  00f2:07e6  PUSH BX
  00f2:07e7  CALLF 0x01e4:002e
  00f2:07ec  LES BX,[BP + 0x8]
  00f2:07ef  LES BX,ES:[BX + 0xa0]
  00f2:07f4  PUSH ES
  00f2:07f5  PUSH BX
  00f2:07f6  CALLF 0x01f5:0009
  00f2:07fb  MOV [0x68],AX
  00f2:07fe  MOV AX,0x2
  00f2:0801  POP BP
  00f2:0802  POP DS
  00f2:0803  RETF 0x4

HELMEN_07_FEB_85_0806:
  00f2:0806  PUSH DS
  00f2:0807  MOV DS,word ptr CS:[0x0]
  00f2:080c  PUSH BP
  00f2:080d  MOV BP,SP
  00f2:080f  MOV AX,word ptr [BP + 0xa]
  00f2:0812  OR AX,word ptr [BP + 0x8]
  00f2:0815  JZ 0x00f2:0834
  00f2:0817  MOV AX,0x0
  00f2:081a  MOV DX,AX
  00f2:081c  LES BX,[BP + 0x8]
  00f2:081f  MOV word ptr ES:[BX],AX
  00f2:0822  MOV word ptr ES:[BX + 0x2],DX
  00f2:0826  MOV AX,word ptr [BP + 0x12]
  00f2:0829  OR AX,word ptr [BP + 0x10]
  00f2:082c  JZ 0x00f2:0834
  00f2:082e  MOV AX,word ptr [BP + 0xe]
  00f2:0831  OR AX,word ptr [BP + 0xc]
  00f2:0834  JNZ 0x00f2:0839
  00f2:0836  JMP 0x00f2:0c1a
  00f2:0839  LES BX,[BP + 0x10]
  00f2:083c  LES AX,ES:[BX]
  00f2:083f  MOV [0x72],AX
  00f2:0842  MOV word ptr [0x74],ES
  00f2:0846  PUSH ES
  00f2:0847  PUSH AX
  00f2:0848  LES BX,[BP + 0xc]
  00f2:084b  PUSH word ptr ES:[BX + 0x8]
  00f2:084f  PUSH word ptr ES:[BX + 0x6]
  00f2:0853  CALLF 0x00ea:0825
  00f2:0858  CMP AX,-0x1
  00f2:085b  JG 0x00f2:0860
  00f2:085d  JMP 0x00f2:0a84
  00f2:0860  LES BX,[BP + 0x14]
  00f2:0863  LEA AX,[BX + 0xb0]
  00f2:0867  MOV [0x7a],AX
  00f2:086a  MOV word ptr [0x7c],ES
  00f2:086e  MOV word ptr [0x7e],0x0
  00f2:0874  LES BX,[BP + 0xc]
  00f2:0877  CMP word ptr ES:[BX + 0x2],0x0
  00f2:087c  JZ 0x00f2:089d
  00f2:087e  LES BX,[0x72]
  00f2:0882  PUSH ES
  00f2:0883  PUSH BX
  00f2:0884  LES BX,[0x7a]
  00f2:0888  PUSH ES
  00f2:0889  PUSH BX
  00f2:088a  MOV AX,0x78
  00f2:088d  PUSH AX
  00f2:088e  MOV AX,0x7e
  00f2:0891  PUSH DS
  00f2:0892  PUSH AX
  00f2:0893  CALLF 0x00ea:0ec6
  00f2:0898  CMP AX,-0x1
  00f2:089b  JLE 0x00f2:08ee
  00f2:089d  LES BX,[0x72]
  00f2:08a1  PUSH ES
  00f2:08a2  PUSH BX
  00f2:08a3  MOV AX,0x76
  00f2:08a6  PUSH DS
  00f2:08a7  PUSH AX
  00f2:08a8  CALLF 0x00ea:0793
  00f2:08ad  CMP AX,-0x1
  00f2:08b0  JG 0x00f2:08b8
  00f2:08b2  MOV AX,0xfeef
  00f2:08b5  JMP 0x00f2:0c1d
  00f2:08b8  MOV AX,0x0
  00f2:08bb  MOV [0x8e],AX
  00f2:08be  MOV [0x80],AX
  00f2:08c1  MOV [0x12b],AL
  00f2:08c4  MOV AL,[0x12b]
  00f2:08c7  RCR AL,0x1
  00f2:08c9  JNC 0x00f2:08ce
  00f2:08cb  JMP 0x00f2:09c9
  00f2:08ce  LES BX,[0x72]
  00f2:08d2  PUSH ES
  00f2:08d3  PUSH BX
  00f2:08d4  LES BX,[0x7a]
  00f2:08d8  PUSH ES
  00f2:08d9  PUSH BX
  00f2:08da  MOV AX,0x78
  00f2:08dd  PUSH AX
  00f2:08de  MOV AX,0x7e
  00f2:08e1  PUSH DS
  00f2:08e2  PUSH AX
  00f2:08e3  CALLF 0x00ea:0ec6
  00f2:08e8  MOV [0x98],AX
  00f2:08eb  CMP AX,-0x1
  00f2:08ee  JG 0x00f2:08f3
  00f2:08f0  JMP 0x00f2:0ad9
  00f2:08f3  MOV AX,[0x7e]
  00f2:08f6  CMP AX,0x1
  00f2:08f9  JA 0x00f2:08fe
  00f2:08fb  JMP 0x00f2:09b9
  00f2:08fe  DEC AX
  00f2:08ff  MOV [0x7e],AX
  00f2:0902  LES BX,[0x7a]
  00f2:0906  PUSH ES
  00f2:0907  PUSH BX
  00f2:0908  PUSH AX
  00f2:0909  MOV AX,0x84
  00f2:090c  PUSH DS
  00f2:090d  PUSH AX
  00f2:090e  MOV AX,0x86
  00f2:0911  PUSH DS
  00f2:0912  PUSH AX
  00f2:0913  CALLF 0x00f0:028b
  00f2:0918  LES BX,[0x7a]
  00f2:091c  MOV SI,word ptr [0x84]
  00f2:0920  LEA AX,[BX + SI]
  00f2:0922  PUSH ES
  00f2:0923  PUSH AX
  00f2:0924  PUSH word ptr [0x86]
  00f2:0928  CALLF 0x00f0:03b2
  00f2:092d  MOV [0x82],AX
  00f2:0930  LES BX,[BP + 0xc]
  00f2:0933  MOV CX,word ptr ES:[BX + 0x2]
  00f2:0937  INC CX
  00f2:0938  CMP CX,AX
  00f2:093a  JNZ 0x00f2:09a7
  00f2:093c  CMP word ptr ES:[BX + 0x2],0x0
  00f2:0941  JNZ 0x00f2:095f
  00f2:0943  LES BX,[0x7a]
  00f2:0947  MOV SI,word ptr [0x84]
  00f2:094b  LEA AX,[BX + SI]
  00f2:094d  PUSH ES
  00f2:094e  PUSH AX
  00f2:094f  PUSH word ptr [0x86]
  00f2:0953  MOV AX,0x88
  00f2:0956  PUSH DS
  00f2:0957  PUSH AX
  00f2:0958  CALLF 0x00f0:02e8
  00f2:095d  JMP 0x00f2:0965
  00f2:095f  MOV word ptr [0x88],0xffff
  00f2:0965  CMP word ptr [0x88],0x0
  00f2:096a  JZ 0x00f2:09b9
  00f2:096c  INC word ptr [0x80]
  00f2:0970  LES BX,[0x7a]
  00f2:0974  PUSH ES
  00f2:0975  PUSH BX
  00f2:0976  PUSH word ptr [0x7e]
  00f2:097a  MOV CX,word ptr [0x84]
  00f2:097e  MOV AX,[0x86]
  00f2:0981  ADD CX,AX
  00f2:0983  PUSH CX
  00f2:0984  MOV CX,0x3c
  00f2:0987  SUB CX,AX
  00f2:0989  PUSH CX
  00f2:098a  MOV AX,0x84
  00f2:098d  PUSH DS
  00f2:098e  PUSH AX
  00f2:098f  MOV AX,0x86
  00f2:0992  PUSH DS
  00f2:0993  PUSH AX
  00f2:0994  CALLF 0x00f0:01fb
  00f2:0999  MOV AX,[0x86]
  00f2:099c  CMP AX,word ptr [0x8e]
  00f2:09a0  JBE 0x00f2:09b9
  00f2:09a2  MOV [0x8e],AX
  00f2:09a5  JMP 0x00f2:09b9
  00f2:09a7  LES BX,[BP + 0xc]
  00f2:09aa  MOV AX,word ptr ES:[BX + 0x2]
  00f2:09ae  CMP AX,word ptr [0x82]
  00f2:09b2  JC 0x00f2:09b9
  00f2:09b4  MOV byte ptr [0x12b],0xff
  00f2:09b9  CMP word ptr [0x98],0x101
  00f2:09bf  JNZ 0x00f2:09c6
  00f2:09c1  MOV byte ptr [0x12b],0xff
  00f2:09c6  JMP 0x00f2:08c4
  00f2:09c9  CMP word ptr [0x80],0x0
  00f2:09ce  JNZ 0x00f2:09d3
  00f2:09d0  JMP 0x00f2:0c1a
  00f2:09d3  MOV AX,[0x8e]
  00f2:09d6  INC AX
  00f2:09d7  MOV [0x8a],AX
  00f2:09da  ADD AX,0x4
  00f2:09dd  MOV [0x8c],AX
  00f2:09e0  MOV DX,0x0
  00f2:09e3  MOV CX,word ptr [0x80]
  00f2:09e7  MOV DI,0x0
  00f2:09ea  CALLF 0x01fc:0050
  00f2:09ef  ADD AX,0xe
  00f2:09f2  ADC DX,0x0
  00f2:09f5  MOV [0x6e],AX
  00f2:09f8  MOV word ptr [0x70],DX
  00f2:09fc  MOV CX,0x6a
  00f2:09ff  PUSH DS
  00f2:0a00  PUSH CX
  00f2:0a01  PUSH DX
  00f2:0a02  PUSH AX
  00f2:0a03  MOV AX,0x0
  00f2:0a06  PUSH AX
  00f2:0a07  CALLF 0x01fa:0087
  00f2:0a0c  CMP AX,-0x1
  00f2:0a0f  JG 0x00f2:0a16
  00f2:0a11  MOV AX,0xfeff
  00f2:0a14  JMP 0x00f2:0a87
  00f2:0a16  MOV AX,0x0
  00f2:0a19  LES DI,[0x6a]
  00f2:0a1d  MOV CX,word ptr [0x6e]
  00f2:0a21  CLD
  00f2:0a22  STOSB.REP ES:DI
  00f2:0a24  LES AX,[0x6a]
  00f2:0a28  PUSH ES
  00f2:0a29  LES BX,[BP + 0x8]
  00f2:0a2c  MOV word ptr ES:[BX],AX
  00f2:0a2f  POP DX
  00f2:0a30  MOV word ptr ES:[BX + 0x2],DX
  00f2:0a34  PUSH DX
  00f2:0a35  PUSH AX
  00f2:0a36  MOV AX,0xe
  00f2:0a39  PUSH AX
  00f2:0a3a  CALLF 0x01e2:0002
  00f2:0a3f  PUSH ES
  00f2:0a40  LES SI,[0x6a]
  00f2:0a44  MOV word ptr ES:[SI],BX
  00f2:0a47  POP DX
  00f2:0a48  MOV word ptr ES:[SI + 0x2],DX
  00f2:0a4c  MOV AX,[0x8a]
  00f2:0a4f  MOV word ptr ES:[SI + 0x4],AX
  00f2:0a53  MOV AX,[0x8c]
  00f2:0a56  MOV word ptr ES:[SI + 0x6],AX
  00f2:0a5a  MOV AX,[0x80]
  00f2:0a5d  MOV word ptr ES:[SI + 0xa],AX
  00f2:0a61  MOV AX,0x0
  00f2:0a64  MOV word ptr ES:[SI + 0x8],AX
  00f2:0a68  MOV word ptr ES:[SI + 0xc],AX
  00f2:0a6c  LES BX,[0x72]
  00f2:0a70  PUSH ES
  00f2:0a71  PUSH BX
  00f2:0a72  PUSH word ptr [0x78]
  00f2:0a76  PUSH word ptr [0x76]
  00f2:0a7a  CALLF 0x00ea:0825
  00f2:0a7f  CMP AX,-0x1
  00f2:0a82  JG 0x00f2:0a89
  00f2:0a84  MOV AX,0xfef0
  00f2:0a87  JMP 0x00f2:0adc
  00f2:0a89  LES BX,[0x6a]
  00f2:0a8d  LES AX,ES:[BX]
  00f2:0a90  MOV [0x90],AX
  00f2:0a93  MOV word ptr [0x92],ES
  00f2:0a97  MOV byte ptr [0x12b],0x0
  00f2:0a9c  LES BX,[0x6a]
  00f2:0aa0  MOV AX,word ptr ES:[BX + 0x8]
  00f2:0aa4  CMP AX,word ptr ES:[BX + 0xa]
  00f2:0aa8  JC 0x00f2:0aad
  00f2:0aaa  JMP 0x00f2:0c1a
  00f2:0aad  MOV AL,[0x12b]
  00f2:0ab0  RCR AL,0x1
  00f2:0ab2  JNC 0x00f2:0ab7
  00f2:0ab4  JMP 0x00f2:0c1a
  00f2:0ab7  LES BX,[0x72]
  00f2:0abb  PUSH ES
  00f2:0abc  PUSH BX
  00f2:0abd  LES BX,[0x7a]
  00f2:0ac1  PUSH ES
  00f2:0ac2  PUSH BX
  00f2:0ac3  MOV AX,0x78
  00f2:0ac6  PUSH AX
  00f2:0ac7  MOV AX,0x7e
  00f2:0aca  PUSH DS
  00f2:0acb  PUSH AX
  00f2:0acc  CALLF 0x00ea:0ec6
  00f2:0ad1  MOV [0x98],AX
  00f2:0ad4  CMP AX,-0x1
  00f2:0ad7  JG 0x00f2:0adf
  00f2:0ad9  MOV AX,0xfeee
  00f2:0adc  JMP 0x00f2:0c1d
  00f2:0adf  MOV AX,[0x7e]
  00f2:0ae2  CMP AX,0x1
  00f2:0ae5  JA 0x00f2:0aea
  00f2:0ae7  JMP 0x00f2:0c0a
  00f2:0aea  DEC AX
  00f2:0aeb  MOV [0x7e],AX
  00f2:0aee  LES BX,[0x7a]
  00f2:0af2  PUSH ES
  00f2:0af3  PUSH BX
  00f2:0af4  PUSH AX
  00f2:0af5  MOV AX,0x84
  00f2:0af8  PUSH DS
  00f2:0af9  PUSH AX
  00f2:0afa  MOV AX,0x86
  00f2:0afd  PUSH DS
  00f2:0afe  PUSH AX
  00f2:0aff  CALLF 0x00f0:028b
  00f2:0b04  LES BX,[0x7a]
  00f2:0b08  MOV SI,word ptr [0x84]
  00f2:0b0c  LEA AX,[BX + SI]
  00f2:0b0e  PUSH ES
  00f2:0b0f  PUSH AX
  00f2:0b10  PUSH word ptr [0x86]
  00f2:0b14  CALLF 0x00f0:03b2
  00f2:0b19  MOV [0x82],AX
  00f2:0b1c  LES BX,[BP + 0xc]
  00f2:0b1f  MOV CX,word ptr ES:[BX + 0x2]
  00f2:0b23  INC CX
  00f2:0b24  CMP CX,AX
  00f2:0b26  JZ 0x00f2:0b2b
  00f2:0b28  JMP 0x00f2:0bf8
  00f2:0b2b  CMP word ptr ES:[BX + 0x2],0x0
  00f2:0b30  JNZ 0x00f2:0b4e
  00f2:0b32  LES BX,[0x7a]
  00f2:0b36  MOV SI,word ptr [0x84]
  00f2:0b3a  LEA AX,[BX + SI]
  00f2:0b3c  PUSH ES
  00f2:0b3d  PUSH AX
  00f2:0b3e  PUSH word ptr [0x86]
  00f2:0b42  MOV AX,0x88
  00f2:0b45  PUSH DS
  00f2:0b46  PUSH AX
  00f2:0b47  CALLF 0x00f0:02e8
  00f2:0b4c  JMP 0x00f2:0b54
  00f2:0b4e  MOV word ptr [0x88],0xffff
  00f2:0b54  CMP word ptr [0x88],0x0
  00f2:0b59  JNZ 0x00f2:0b5e
  00f2:0b5b  JMP 0x00f2:0c0a
  00f2:0b5e  LES BX,[0x7a]
  00f2:0b62  PUSH ES
  00f2:0b63  PUSH BX
  00f2:0b64  PUSH word ptr [0x7e]
  00f2:0b68  MOV CX,word ptr [0x84]
  00f2:0b6c  MOV AX,[0x86]
  00f2:0b6f  ADD CX,AX
  00f2:0b71  PUSH CX
  00f2:0b72  MOV CX,0x3c
  00f2:0b75  SUB CX,AX
  00f2:0b77  PUSH CX
  00f2:0b78  MOV AX,0x84
  00f2:0b7b  PUSH DS
  00f2:0b7c  PUSH AX
  00f2:0b7d  MOV AX,0x86
  00f2:0b80  PUSH DS
  00f2:0b81  PUSH AX
  00f2:0b82  CALLF 0x00f0:01fb
  00f2:0b87  LES BX,[0x6a]
  00f2:0b8b  MOV AX,word ptr ES:[BX + 0x4]
  00f2:0b8f  CMP AX,word ptr [0x86]
  00f2:0b93  JNC 0x00f2:0b98
  00f2:0b95  MOV [0x86],AX
  00f2:0b98  LES BX,[0x7a]
  00f2:0b9c  MOV SI,word ptr [0x84]
  00f2:0ba0  LEA SI,[BX + SI]
  00f2:0ba2  PUSH ES
  00f2:0ba3  LES DI,[0x90]
  00f2:0ba7  MOV CX,word ptr [0x86]
  00f2:0bab  PUSH DS
  00f2:0bac  MOV DS,word ptr [BP + -0x2]
  00f2:0baf  CLD
  00f2:0bb0  MOVSB.REP ES:DI,SI
  00f2:0bb2  POP DS
  00f2:0bb3  POP CX
  00f2:0bb4  MOV SI,word ptr [0x8c]
  00f2:0bb8  SUB SI,0x2
  00f2:0bbb  LES BX,[0x90]
  00f2:0bbf  LEA AX,[BX + SI]
  00f2:0bc1  MOV [0x94],AX
  00f2:0bc4  MOV word ptr [0x96],ES
  00f2:0bc8  LES BX,[0x7a]
  00f2:0bcc  PUSH ES
  00f2:0bcd  PUSH BX
  00f2:0bce  PUSH word ptr [0x7e]
  00f2:0bd2  LES BX,[0x94]
  00f2:0bd6  PUSH ES
  00f2:0bd7  PUSH BX
  00f2:0bd8  CALLF 0x00f0:02e8
  00f2:0bdd  LES BX,[0x6a]
  00f2:0be1  INC word ptr ES:[BX + 0x8]
  00f2:0be5  LES BX,[0x90]
  00f2:0be9  MOV SI,word ptr [0x8c]
  00f2:0bed  LEA AX,[BX + SI]
  00f2:0bef  MOV [0x90],AX
  00f2:0bf2  MOV word ptr [0x92],ES
  00f2:0bf6  JMP 0x00f2:0c0a
  00f2:0bf8  LES BX,[BP + 0xc]
  00f2:0bfb  MOV AX,word ptr ES:[BX + 0x2]
  00f2:0bff  CMP AX,word ptr [0x82]
  00f2:0c03  JC 0x00f2:0c0a
  00f2:0c05  MOV byte ptr [0x12b],0xff
  00f2:0c0a  CMP word ptr [0x98],0x101
  00f2:0c10  JNZ 0x00f2:0c17
  00f2:0c12  MOV byte ptr [0x12b],0xff
  00f2:0c17  JMP 0x00f2:0a9c
  00f2:0c1a  MOV AX,0x2
  00f2:0c1d  POP BP
  00f2:0c1e  POP DS
  00f2:0c1f  RETF 0x10

FUN_00f2_0c22:
  00f2:0c22  PUSH BP
  00f2:0c23  MOV BP,SP
  00f2:0c25  CMP word ptr [BP + 0x4],0x0
  00f2:0c29  JZ 0x00f2:0c6a
  00f2:0c2b  MOV word ptr [0x9a],0x0
  00f2:0c31  MOV AX,word ptr [BP + 0x4]
  00f2:0c34  DEC AX
  00f2:0c35  MOV CX,word ptr [0x9a]
  00f2:0c39  CMP AX,CX
  00f2:0c3b  JC 0x00f2:0c6a
  00f2:0c3d  LES BX,[BP + 0xa]
  00f2:0c40  MOV SI,CX
  00f2:0c42  MOV AL,byte ptr ES:[BX + SI]
  00f2:0c45  MOV [0x12c],AL
  00f2:0c48  CMP AL,0x61
  00f2:0c4a  JC 0x00f2:0c57
  00f2:0c4c  CMP AL,0x7a
  00f2:0c4e  JA 0x00f2:0c57
  00f2:0c50  SUB AL,0x20
  00f2:0c52  LES BX,[BP + 0x6]
  00f2:0c55  JMP 0x00f2:0c61
  00f2:0c57  MOV AL,[0x12c]
  00f2:0c5a  LES BX,[BP + 0x6]
  00f2:0c5d  MOV SI,word ptr [0x9a]
  00f2:0c61  MOV byte ptr ES:[BX + SI],AL
  00f2:0c64  INC word ptr [0x9a]
  00f2:0c68  JNZ 0x00f2:0c31
  00f2:0c6a  POP BP
  00f2:0c6b  RET 0xa

FUN_00f2_0c6e:
  00f2:0c6e  PUSH BP
  00f2:0c6f  MOV BP,SP
  00f2:0c71  MOV AX,0xffff
  00f2:0c74  LES BX,[BP + 0x8]
  00f2:0c77  MOV word ptr ES:[BX],AX
  00f2:0c7a  LES BX,[BP + 0x4]
  00f2:0c7d  MOV word ptr ES:[BX],AX
  00f2:0c80  LES BX,[BP + 0xc]
  00f2:0c83  CMP byte ptr ES:[BX + 0x1b4],0x0
  00f2:0c89  JZ 0x00f2:0ccf
  00f2:0c8b  MOV AL,0x0
  00f2:0c8d  MOV DI,0x12d
  00f2:0c90  MOV CX,0xb
  00f2:0c93  PUSH DS
  00f2:0c94  POP ES
  00f2:0c95  CLD
  00f2:0c96  STOSB.REP ES:DI
  00f2:0c98  LES BX,[BP + 0xc]
  00f2:0c9b  LES BX,ES:[BX + 0xa0]
  00f2:0ca0  PUSH ES
  00f2:0ca1  PUSH BX
  00f2:0ca2  MOV AX,0x12d
  00f2:0ca5  PUSH DS
  00f2:0ca6  PUSH AX
  00f2:0ca7  CALLF 0x01f5:0036
  00f2:0cac  MOV [0x9c],AX
  00f2:0caf  CMP AX,-0x1
  00f2:0cb2  JLE 0x00f2:0ccf
  00f2:0cb4  CMP byte ptr [0x12d],0x0
  00f2:0cb9  JZ 0x00f2:0ccf
  00f2:0cbb  MOV AL,[0x12f]
  00f2:0cbe  MOV AH,0x0
  00f2:0cc0  LES BX,[BP + 0x8]
  00f2:0cc3  MOV word ptr ES:[BX],AX
  00f2:0cc6  MOV AX,[0x136]
  00f2:0cc9  LES BX,[BP + 0x4]
  00f2:0ccc  MOV word ptr ES:[BX],AX
  00f2:0ccf  POP BP
  00f2:0cd0  RET 0xc

FUN_00f2_0cd3:
  00f2:0cd3  PUSH BP
  00f2:0cd4  MOV BP,SP
  00f2:0cd6  LES DI,[BP + 0x10]
  00f2:0cd9  MOV AL,0x0
  00f2:0cdb  MOV CX,word ptr [BP + 0xc]
  00f2:0cde  CLD
  00f2:0cdf  MOV DX,CX
  00f2:0ce1  JCXZ 0x00f2:0ce9
  00f2:0ce3  SCASB.REPNE ES:DI
  00f2:0ce5  JNZ 0x00f2:0cdf
  00f2:0ce7  SUB DX,CX
  00f2:0ce9  DEC DX
  00f2:0cea  MOV word ptr [0xa2],DX
  00f2:0cee  CMP DX,-0x1
  00f2:0cf1  JNZ 0x00f2:0cf9
  00f2:0cf3  MOV AX,word ptr [BP + 0xc]
  00f2:0cf6  MOV [0xa2],AX
  00f2:0cf9  MOV AL,byte ptr [BP + 0x4]
  00f2:0cfc  RCR AL,0x1
  00f2:0cfe  JNC 0x00f2:0d1d
  00f2:0d00  LES BX,[BP + 0x10]
  00f2:0d03  PUSH ES
  00f2:0d04  PUSH BX
  00f2:0d05  MOV AX,0x138
  00f2:0d08  PUSH DS
  00f2:0d09  PUSH AX
  00f2:0d0a  PUSH word ptr [0xa2]
  00f2:0d0e  CALL 0x00f2:0c22
  00f2:0d11  MOV AX,0x138
  00f2:0d14  MOV [0x9e],AX
  00f2:0d17  MOV word ptr [0xa0],DS
  00f2:0d1b  JMP 0x00f2:0d27
  00f2:0d1d  LES AX,[BP + 0x10]
  00f2:0d20  MOV [0x9e],AX
  00f2:0d23  MOV word ptr [0xa0],ES
  00f2:0d27  MOV SI,word ptr [BP + 0xe]
  00f2:0d2a  SUB SI,0x2
  00f2:0d2d  LES BX,[BP + 0x10]
  00f2:0d30  LEA BX,[BX + SI]
  00f2:0d32  MOV word ptr [0xa4],BX
  00f2:0d36  MOV word ptr [0xa6],ES
  00f2:0d3a  CMP word ptr ES:[BX],0x3e8
  00f2:0d3f  JC 0x00f2:0d6d
  00f2:0d41  MOV AX,word ptr [BP + 0x6]
  00f2:0d44  CMP AX,word ptr [0xa2]
  00f2:0d48  JA 0x00f2:0d8d
  00f2:0d4a  MOV CX,AX
  00f2:0d4c  LES SI,[0x9e]
  00f2:0d50  PUSH ES
  00f2:0d51  LES DI,[BP + 0x8]
  00f2:0d54  PUSH DS
  00f2:0d55  MOV DS,word ptr [BP + -0x2]
  00f2:0d58  CLD
  00f2:0d59  MOV DX,CX
  00f2:0d5b  JCXZ 0x00f2:0d63
  00f2:0d5d  CMPSB.REPE ES:DI,SI
  00f2:0d5f  JZ 0x00f2:0d59
  00f2:0d61  SUB DX,CX
  00f2:0d63  DEC DX
  00f2:0d64  POP DS
  00f2:0d65  CMP DX,-0x1
  00f2:0d68  POP CX
  00f2:0d69  JNZ 0x00f2:0d8d
  00f2:0d6b  JMP 0x00f2:0d89
  00f2:0d6d  LES BX,[BP + 0x8]
  00f2:0d70  PUSH ES
  00f2:0d71  PUSH BX
  00f2:0d72  PUSH word ptr [BP + 0x6]
  00f2:0d75  LES BX,[0x9e]
  00f2:0d79  PUSH ES
  00f2:0d7a  PUSH BX
  00f2:0d7b  PUSH word ptr [0xa2]
  00f2:0d7f  CALLF 0x01f9:0087
  00f2:0d84  CMP AX,0x2
  00f2:0d87  JL 0x00f2:0d8d
  00f2:0d89  MOV AL,0xff
  00f2:0d8b  JMP 0x00f2:0d8f
  00f2:0d8d  MOV AL,0x0
  00f2:0d8f  POP BP
  00f2:0d90  RET 0x10

HELMEN_07_FEB_85_0d93:
  00f2:0d93  PUSH DS
  00f2:0d94  MOV DS,word ptr CS:[0x0]
  00f2:0d99  PUSH BP
  00f2:0d9a  MOV BP,SP
  00f2:0d9c  MOV AX,word ptr [BP + 0x14]
  00f2:0d9f  OR AX,word ptr [BP + 0x12]
  00f2:0da2  JZ 0x00f2:0db5
  00f2:0da4  LES BX,[BP + 0x12]
  00f2:0da7  MOV AX,word ptr ES:[BX + 0x2]
  00f2:0dab  OR AX,word ptr ES:[BX]
  00f2:0dae  JZ 0x00f2:0db5
  00f2:0db0  CMP word ptr ES:[BX + 0x8],0x0
  00f2:0db5  JNZ 0x00f2:0dba
  00f2:0db7  JMP 0x00f2:0e79
  00f2:0dba  MOV AX,word ptr ES:[BX + 0x4]
  00f2:0dbe  CMP AX,word ptr [BP + 0xa]
  00f2:0dc1  JC 0x00f2:0e2e
  00f2:0dc3  LES BX,[BP + 0x12]
  00f2:0dc6  MOV AX,word ptr [BP + 0x10]
  00f2:0dc9  CMP word ptr ES:[BX + 0x8],AX
  00f2:0dcd  JBE 0x00f2:0e0d
  00f2:0dcf  LES BX,ES:[BX]
  00f2:0dd2  PUSH ES
  00f2:0dd3  PUSH BX
  00f2:0dd4  LES BX,[BP + 0x12]
  00f2:0dd7  MUL word ptr ES:[BX + 0x6]
  00f2:0ddb  PUSH AX
  00f2:0ddc  CALLF 0x01e2:0002
  00f2:0de1  MOV word ptr [0xa8],BX
  00f2:0de5  MOV word ptr [0xaa],ES
  00f2:0de9  PUSH ES
  00f2:0dea  PUSH BX
  00f2:0deb  LES BX,[BP + 0x12]
  00f2:0dee  PUSH word ptr ES:[BX + 0x6]
  00f2:0df2  PUSH word ptr ES:[BX + 0x4]
  00f2:0df6  LES BX,[BP + 0xc]
  00f2:0df9  PUSH ES
  00f2:0dfa  PUSH BX
  00f2:0dfb  PUSH word ptr [BP + 0xa]
  00f2:0dfe  PUSH word ptr [BP + 0x8]
  00f2:0e01  CALL 0x00f2:0cd3
  00f2:0e04  RCR AL,0x1
  00f2:0e06  JNC 0x00f2:0e0d
  00f2:0e08  MOV AX,word ptr [BP + 0x10]
  00f2:0e0b  JMP 0x00f2:0e7c
  00f2:0e0d  LES BX,[BP + 0x12]
  00f2:0e10  LES AX,ES:[BX]
  00f2:0e13  MOV [0xa8],AX
  00f2:0e16  MOV word ptr [0xaa],ES
  00f2:0e1a  MOV word ptr [0xac],0x0
  00f2:0e20  LES BX,[BP + 0x12]
  00f2:0e23  MOV AX,word ptr ES:[BX + 0x8]
  00f2:0e27  DEC AX
  00f2:0e28  MOV CX,word ptr [0xac]
  00f2:0e2c  CMP AX,CX
  00f2:0e2e  JC 0x00f2:0e79
  00f2:0e30  CMP word ptr [BP + 0x10],CX
  00f2:0e33  JZ 0x00f2:0e5d
  00f2:0e35  LES BX,[0xa8]
  00f2:0e39  PUSH ES
  00f2:0e3a  PUSH BX
  00f2:0e3b  LES BX,[BP + 0x12]
  00f2:0e3e  PUSH word ptr ES:[BX + 0x6]
  00f2:0e42  PUSH word ptr ES:[BX + 0x4]
  00f2:0e46  LES BX,[BP + 0xc]
  00f2:0e49  PUSH ES
  00f2:0e4a  PUSH BX
  00f2:0e4b  PUSH word ptr [BP + 0xa]
  00f2:0e4e  PUSH word ptr [BP + 0x8]
  00f2:0e51  CALL 0x00f2:0cd3
  00f2:0e54  RCR AL,0x1
  00f2:0e56  JNC 0x00f2:0e5d
  00f2:0e58  MOV AX,[0xac]
  00f2:0e5b  JMP 0x00f2:0e7c
  00f2:0e5d  LES BX,[0xa8]
  00f2:0e61  PUSH ES
  00f2:0e62  LES SI,[BP + 0x12]
  00f2:0e65  MOV SI,word ptr ES:[SI + 0x6]
  00f2:0e69  POP ES
  00f2:0e6a  LEA AX,[BX + SI]
  00f2:0e6c  MOV [0xa8],AX
  00f2:0e6f  MOV word ptr [0xaa],ES
  00f2:0e73  INC word ptr [0xac]
  00f2:0e77  JNZ 0x00f2:0e20
  00f2:0e79  MOV AX,0xffff
  00f2:0e7c  POP BP
  00f2:0e7d  POP DS
  00f2:0e7e  RETF 0xe

FUN_00f2_0e81:
  00f2:0e81  PUSH BP
  00f2:0e82  MOV BP,SP
  00f2:0e84  MOV AX,0xffff
  00f2:0e87  LES BX,[BP + 0xa]
  00f2:0e8a  MOV word ptr ES:[BX],AX
  00f2:0e8d  LES BX,[BP + 0x6]
  00f2:0e90  MOV word ptr ES:[BX],AX
  00f2:0e93  MOV SI,word ptr [BP + 0x10]
  00f2:0e96  SHL SI,0x1
  00f2:0e98  SHL SI,0x1
  00f2:0e9a  LES BX,[BP + 0x18]
  00f2:0e9d  LES BX,ES:[BX + SI + 0x1b5]
  00f2:0ea2  PUSH ES
  00f2:0ea3  PUSH BX
  00f2:0ea4  PUSH word ptr [BP + 0xe]
  00f2:0ea7  LES BX,[BP + 0x14]
  00f2:0eaa  PUSH ES
  00f2:0eab  PUSH BX
  00f2:0eac  PUSH word ptr [BP + 0x12]
  00f2:0eaf  PUSH word ptr [BP + 0x4]
  00f2:0eb2  CALLF 0x00f2:0d93
  00f2:0eb7  LES BX,[BP + 0x6]
  00f2:0eba  MOV word ptr ES:[BX],AX
  00f2:0ebd  CMP AX,-0x1
  00f2:0ec0  JZ 0x00f2:0ecf
  00f2:0ec2  MOV AX,word ptr [BP + 0x10]
  00f2:0ec5  LES BX,[BP + 0xa]
  00f2:0ec8  MOV word ptr ES:[BX],AX
  00f2:0ecb  POP BP
  00f2:0ecc  RET 0x18
  00f2:0ecf  MOV word ptr [0xae],0x0
  00f2:0ed5  MOV AX,[0xae]
  00f2:0ed8  CMP AX,0x3
  00f2:0edb  JNC 0x00f2:0ecb
  00f2:0edd  LES BX,[BP + 0x6]
  00f2:0ee0  CMP word ptr ES:[BX],-0x1
  00f2:0ee4  JNZ 0x00f2:0ecb
  00f2:0ee6  CMP word ptr [BP + 0x10],AX
  00f2:0ee9  JZ 0x00f2:0f23
  00f2:0eeb  SHL AX,0x1
  00f2:0eed  SHL AX,0x1
  00f2:0eef  MOV SI,AX
  00f2:0ef1  LES BX,[BP + 0x18]
  00f2:0ef4  LES BX,ES:[BX + SI + 0x1b5]
  00f2:0ef9  PUSH ES
  00f2:0efa  PUSH BX
  00f2:0efb  MOV AX,0x0
  00f2:0efe  PUSH AX
  00f2:0eff  LES BX,[BP + 0x14]
  00f2:0f02  PUSH ES
  00f2:0f03  PUSH BX
  00f2:0f04  PUSH word ptr [BP + 0x12]
  00f2:0f07  PUSH word ptr [BP + 0x4]
  00f2:0f0a  CALLF 0x00f2:0d93
  00f2:0f0f  LES BX,[BP + 0x6]
  00f2:0f12  MOV word ptr ES:[BX],AX
  00f2:0f15  CMP AX,-0x1
  00f2:0f18  JZ 0x00f2:0f23
  00f2:0f1a  MOV AX,[0xae]
  00f2:0f1d  LES BX,[BP + 0xa]
  00f2:0f20  MOV word ptr ES:[BX],AX
  00f2:0f23  INC word ptr [0xae]
  00f2:0f27  JMP 0x00f2:0ed5

FUN_00f2_0f29:
  00f2:0f29  PUSH BP
  00f2:0f2a  MOV BP,SP
  00f2:0f2c  MOV AX,0xffff
  00f2:0f2f  LES BX,[BP + 0x8]
  00f2:0f32  MOV word ptr ES:[BX],AX
  00f2:0f35  LES BX,[BP + 0x4]
  00f2:0f38  MOV word ptr ES:[BX],AX
  00f2:0f3b  LES BX,[BP + 0x16]
  00f2:0f3e  LES AX,ES:[BX + 0x1b5]
  00f2:0f43  MOV [0xb2],AX
  00f2:0f46  MOV word ptr [0xb4],ES
  00f2:0f4a  MOV DI,ES
  00f2:0f4c  OR DI,AX
  00f2:0f4e  JNZ 0x00f2:0f53
  00f2:0f50  JMP 0x00f2:1072
  00f2:0f53  LES BX,[0xb2]
  00f2:0f57  MOV AX,word ptr ES:[BX + 0x4]
  00f2:0f5b  CMP AX,word ptr [BP + 0x10]
  00f2:0f5e  JNC 0x00f2:0f63
  00f2:0f60  JMP 0x00f2:1072
  00f2:0f63  CMP word ptr [BP + 0xe],0x0
  00f2:0f67  JNZ 0x00f2:0fe8
  00f2:0f69  MOV AX,word ptr [BP + 0xc]
  00f2:0f6c  CMP AX,0x5
  00f2:0f6f  JNC 0x00f2:0fe8
  00f2:0f71  LES BX,[0xb2]
  00f2:0f75  LES BX,ES:[BX]
  00f2:0f78  PUSH ES
  00f2:0f79  PUSH BX
  00f2:0f7a  LES BX,[0xb2]
  00f2:0f7e  MUL word ptr ES:[BX + 0x6]
  00f2:0f82  PUSH AX
  00f2:0f83  CALLF 0x01e2:0002
  00f2:0f88  MOV word ptr [0xb6],BX
  00f2:0f8c  MOV word ptr [0xb8],ES
  00f2:0f90  PUSH ES
  00f2:0f91  LES SI,[0xb2]
  00f2:0f95  MOV CX,word ptr ES:[SI + 0x4]
  00f2:0f99  MOV DI,BX
  00f2:0f9b  MOV AL,0x0
  00f2:0f9d  POP ES
  00f2:0f9e  CLD
  00f2:0f9f  MOV DX,CX
  00f2:0fa1  JCXZ 0x00f2:0fa9
  00f2:0fa3  SCASB.REPNE ES:DI
  00f2:0fa5  JNZ 0x00f2:0f9f
  00f2:0fa7  SUB DX,CX
  00f2:0fa9  DEC DX
  00f2:0faa  MOV word ptr [0xba],DX
  00f2:0fae  CMP DX,-0x1
  00f2:0fb1  JNZ 0x00f2:0fbe
  00f2:0fb3  LES BX,[0xb2]
  00f2:0fb7  MOV AX,word ptr ES:[BX + 0x4]
  00f2:0fbb  MOV [0xba],AX
  00f2:0fbe  MOV AX,word ptr [BP + 0x10]
  00f2:0fc1  CMP AX,word ptr [0xba]
  00f2:0fc5  JA 0x00f2:0fe8
  00f2:0fc7  MOV CX,AX
  00f2:0fc9  LES SI,[0xb6]
  00f2:0fcd  PUSH ES
  00f2:0fce  LES DI,[BP + 0x12]
  00f2:0fd1  PUSH DS
  00f2:0fd2  MOV DS,word ptr [BP + -0x2]
  00f2:0fd5  CLD
  00f2:0fd6  MOV DX,CX
  00f2:0fd8  JCXZ 0x00f2:0fe0
  00f2:0fda  CMPSB.REPE ES:DI,SI
  00f2:0fdc  JZ 0x00f2:0fd6
  00f2:0fde  SUB DX,CX
  00f2:0fe0  DEC DX
  00f2:0fe1  POP DS
  00f2:0fe2  CMP DX,-0x1
  00f2:0fe5  POP CX
  00f2:0fe6  JZ 0x00f2:1061
  00f2:0fe8  LES BX,[0xb2]
  00f2:0fec  LES AX,ES:[BX]
  00f2:0fef  MOV [0xb6],AX
  00f2:0ff2  MOV word ptr [0xb8],ES
  00f2:0ff6  MOV word ptr [0xb0],0x0
  00f2:0ffc  MOV AX,[0xb0]
  00f2:0fff  CMP AX,0x5
  00f2:1002  JNC 0x00f2:1072
  00f2:1004  CMP word ptr [BP + 0xc],AX
  00f2:1007  JZ 0x00f2:1076
  00f2:1009  LES BX,[0xb2]
  00f2:100d  MOV CX,word ptr ES:[BX + 0x4]
  00f2:1011  LES DI,[0xb6]
  00f2:1015  MOV AL,0x0
  00f2:1017  CLD
  00f2:1018  MOV DX,CX
  00f2:101a  JCXZ 0x00f2:1022
  00f2:101c  SCASB.REPNE ES:DI
  00f2:101e  JNZ 0x00f2:1018
  00f2:1020  SUB DX,CX
  00f2:1022  DEC DX
  00f2:1023  MOV word ptr [0xba],DX
  00f2:1027  CMP DX,-0x1
  00f2:102a  JNZ 0x00f2:1037
  00f2:102c  LES BX,[0xb2]
  00f2:1030  MOV AX,word ptr ES:[BX + 0x4]
  00f2:1034  MOV [0xba],AX
  00f2:1037  MOV AX,word ptr [BP + 0x10]
  00f2:103a  CMP AX,word ptr [0xba]
  00f2:103e  JA 0x00f2:1076
  00f2:1040  MOV CX,AX
  00f2:1042  LES SI,[0xb6]
  00f2:1046  PUSH ES
  00f2:1047  LES DI,[BP + 0x12]
  00f2:104a  PUSH DS
  00f2:104b  MOV DS,word ptr [BP + -0x2]
  00f2:104e  CLD
  00f2:104f  MOV DX,CX
  00f2:1051  JCXZ 0x00f2:1059
  00f2:1053  CMPSB.REPE ES:DI,SI
  00f2:1055  JZ 0x00f2:104f
  00f2:1057  SUB DX,CX
  00f2:1059  DEC DX
  00f2:105a  POP DS
  00f2:105b  CMP DX,-0x1
  00f2:105e  POP CX
  00f2:105f  JNZ 0x00f2:1076
  00f2:1061  LES BX,[BP + 0x8]
  00f2:1064  MOV word ptr ES:[BX],0x0
  00f2:1069  MOV AX,[0xb0]
  00f2:106c  LES BX,[BP + 0x4]
  00f2:106f  MOV word ptr ES:[BX],AX
  00f2:1072  POP BP
  00f2:1073  RET 0x16
  00f2:1076  LES BX,[0xb6]
  00f2:107a  PUSH ES
  00f2:107b  LES SI,[0xb2]
  00f2:107f  MOV SI,word ptr ES:[SI + 0x6]
  00f2:1083  POP ES
  00f2:1084  LEA AX,[BX + SI]
  00f2:1086  MOV [0xb6],AX
  00f2:1089  MOV word ptr [0xb8],ES
  00f2:108d  INC word ptr [0xb0]
  00f2:1091  JMP 0x00f2:0ffc

FUN_00f2_1094:
  00f2:1094  PUSH BP
  00f2:1095  MOV BP,SP
  00f2:1097  LES BX,[BP + 0xa]
  00f2:109a  CMP byte ptr ES:[BX],0x2a
  00f2:109e  JNZ 0x00f2:10bd
  00f2:10a0  LES BX,[BP + 0x6]
  00f2:10a3  CMP word ptr ES:[BX],0x0
  00f2:10a7  JZ 0x00f2:10b9
  00f2:10a9  LES BX,[BP + 0x6]
  00f2:10ac  MOV SI,word ptr ES:[BX]
  00f2:10af  DEC SI
  00f2:10b0  LES BX,[BP + 0xa]
  00f2:10b3  CMP byte ptr ES:[BX + SI],0x2a
  00f2:10b7  JNZ 0x00f2:10bd
  00f2:10b9  MOV AL,0x0
  00f2:10bb  JMP 0x00f2:111c
  00f2:10bd  LES BX,[BP + 0xa]
  00f2:10c0  CMP byte ptr ES:[BX],0x2a
  00f2:10c4  JZ 0x00f2:10fe
  00f2:10c6  LES BX,[BP + 0x6]
  00f2:10c9  MOV AX,word ptr ES:[BX]
  00f2:10cc  CMP AX,word ptr [BP + 0x4]
  00f2:10cf  JNC 0x00f2:10d4
  00f2:10d1  INC word ptr ES:[BX]
  00f2:10d4  LES BX,[BP + 0x6]
  00f2:10d7  MOV AX,word ptr ES:[BX]
  00f2:10da  DEC AX
  00f2:10db  MOV [0xbc],AX
  00f2:10de  MOV AX,[0xbc]
  00f2:10e1  OR AX,AX
  00f2:10e3  JZ 0x00f2:10f7
  00f2:10e5  DEC AX
  00f2:10e6  LES BX,[BP + 0xa]
  00f2:10e9  MOV SI,AX
  00f2:10eb  MOV CL,byte ptr ES:[BX + SI]
  00f2:10ee  MOV DI,word ptr [0xbc]
  00f2:10f2  MOV byte ptr ES:[BX + DI],CL
  00f2:10f5  JMP 0x00f2:10db
  00f2:10f7  LES BX,[BP + 0xa]
  00f2:10fa  MOV byte ptr ES:[BX],0x2a
  00f2:10fe  LES BX,[BP + 0x6]
  00f2:1101  MOV AX,word ptr ES:[BX]
  00f2:1104  CMP AX,word ptr [BP + 0x4]
  00f2:1107  JNC 0x00f2:110c
  00f2:1109  INC word ptr ES:[BX]
  00f2:110c  LES BX,[BP + 0x6]
  00f2:110f  MOV SI,word ptr ES:[BX]
  00f2:1112  DEC SI
  00f2:1113  LES BX,[BP + 0xa]
  00f2:1116  MOV byte ptr ES:[BX + SI],0x2a
  00f2:111a  MOV AL,0xff
  00f2:111c  POP BP
  00f2:111d  RET 0xa

HELMEN_07_FEB_85_1120:
  00f2:1120  PUSH DS
  00f2:1121  MOV DS,word ptr CS:[0x0]
  00f2:1126  PUSH BP
  00f2:1127  MOV BP,SP
  00f2:1129  MOV AX,0xffff
  00f2:112c  LES BX,[BP + 0xc]
  00f2:112f  MOV word ptr ES:[BX],AX
  00f2:1132  LES BX,[BP + 0x8]
  00f2:1135  MOV word ptr ES:[BX],0x0
  00f2:113a  MOV [0xc0],AX
  00f2:113d  LES AX,[BP + 0x12]
  00f2:1140  MOV [0xc6],AX
  00f2:1143  MOV word ptr [0xc8],ES
  00f2:1147  MOV AX,word ptr [BP + 0x10]
  00f2:114a  MOV [0xca],AX
  00f2:114d  LES BX,[BP + 0x16]
  00f2:1150  PUSH ES
  00f2:1151  PUSH BX
  00f2:1152  MOV AX,0xc2
  00f2:1155  PUSH DS
  00f2:1156  PUSH AX
  00f2:1157  MOV AX,0xc4
  00f2:115a  PUSH DS
  00f2:115b  PUSH AX
  00f2:115c  CALL 0x00f2:0c6e
  00f2:115f  CMP word ptr [0xc2],0x3
  00f2:1164  JC 0x00f2:116f
  00f2:1166  MOV AX,0x0
  00f2:1169  MOV [0xc2],AX
  00f2:116c  MOV [0xc4],AX
  00f2:116f  LES BX,[BP + 0x16]
  00f2:1172  PUSH ES
  00f2:1173  PUSH BX
  00f2:1174  LES BX,[0xc6]
  00f2:1178  PUSH ES
  00f2:1179  PUSH BX
  00f2:117a  PUSH word ptr [0xca]
  00f2:117e  PUSH word ptr [0xc2]
  00f2:1182  PUSH word ptr [0xc4]
  00f2:1186  MOV AX,0xc0
  00f2:1189  PUSH DS
  00f2:118a  PUSH AX
  00f2:118b  MOV AX,0xbe
  00f2:118e  PUSH DS
  00f2:118f  PUSH AX
  00f2:1190  MOV AL,0x0
  00f2:1192  PUSH AX
  00f2:1193  CALL 0x00f2:0e81
  00f2:1196  CMP word ptr [0xc0],-0x1
  00f2:119b  JNZ 0x00f2:11e5
  00f2:119d  LES BX,[0xc6]
  00f2:11a1  PUSH ES
  00f2:11a2  PUSH BX
  00f2:11a3  LES BX,[BP + 0x16]
  00f2:11a6  LEA AX,[BX + 0xb0]
  00f2:11aa  PUSH ES
  00f2:11ab  PUSH AX
  00f2:11ac  PUSH word ptr [0xca]
  00f2:11b0  CALL 0x00f2:0c22
  00f2:11b3  LES BX,[BP + 0x16]
  00f2:11b6  LEA AX,[BX + 0xb0]
  00f2:11ba  MOV [0xc6],AX
  00f2:11bd  MOV word ptr [0xc8],ES
  00f2:11c1  LES BX,[BP + 0x16]
  00f2:11c4  PUSH ES
  00f2:11c5  PUSH BX
  00f2:11c6  LES BX,[0xc6]
  00f2:11ca  PUSH ES
  00f2:11cb  PUSH BX
  00f2:11cc  PUSH word ptr [0xca]
  00f2:11d0  PUSH word ptr [0xc2]
  00f2:11d4  PUSH word ptr [0xc4]
  00f2:11d8  MOV AX,0xc0
  00f2:11db  PUSH DS
  00f2:11dc  PUSH AX
  00f2:11dd  MOV AX,0xbe
  00f2:11e0  PUSH DS
  00f2:11e1  PUSH AX
  00f2:11e2  CALL 0x00f2:0f29
  00f2:11e5  CMP word ptr [0xc0],-0x1
  00f2:11ea  JNZ 0x00f2:1229
  00f2:11ec  LES BX,[0xc6]
  00f2:11f0  PUSH ES
  00f2:11f1  PUSH BX
  00f2:11f2  MOV AX,0xca
  00f2:11f5  PUSH DS
  00f2:11f6  PUSH AX
  00f2:11f7  MOV AX,0x78
  00f2:11fa  PUSH AX
  00f2:11fb  CALL 0x00f2:1094
  00f2:11fe  RCR AL,0x1
  00f2:1200  JNC 0x00f2:1229
  00f2:1202  LES BX,[BP + 0x16]
  00f2:1205  PUSH ES
  00f2:1206  PUSH BX
  00f2:1207  LES BX,[0xc6]
  00f2:120b  PUSH ES
  00f2:120c  PUSH BX
  00f2:120d  PUSH word ptr [0xca]
  00f2:1211  PUSH word ptr [0xc2]
  00f2:1215  PUSH word ptr [0xc4]
  00f2:1219  MOV AX,0xc0
  00f2:121c  PUSH DS
  00f2:121d  PUSH AX
  00f2:121e  MOV AX,0xbe
  00f2:1221  PUSH DS
  00f2:1222  PUSH AX
  00f2:1223  MOV AL,0xff
  00f2:1225  PUSH AX
  00f2:1226  CALL 0x00f2:0e81
  00f2:1229  CMP word ptr [0xc0],-0x1
  00f2:122e  JZ 0x00f2:12a0
  00f2:1230  LES BX,[BP + 0x16]
  00f2:1233  PUSH ES
  00f2:1234  PUSH BX
  00f2:1235  PUSH word ptr [0xc0]
  00f2:1239  PUSH word ptr [0xbe]
  00f2:123d  MOV AL,0xff
  00f2:123f  PUSH AX
  00f2:1240  CALL 0x00f2:138b
  00f2:1243  MOV SI,word ptr [0xc0]
  00f2:1247  SHL SI,0x1
  00f2:1249  SHL SI,0x1
  00f2:124b  LES BX,[BP + 0x16]
  00f2:124e  LES BX,ES:[BX + SI + 0x1b5]
  00f2:1253  MOV word ptr [0xcc],BX
  00f2:1257  MOV word ptr [0xce],ES
  00f2:125b  LES BX,ES:[BX]
  00f2:125e  PUSH ES
  00f2:125f  PUSH BX
  00f2:1260  MOV AX,[0xbe]
  00f2:1263  LES BX,[0xcc]
  00f2:1267  MUL word ptr ES:[BX + 0x6]
  00f2:126b  PUSH AX
  00f2:126c  CALLF 0x01e2:0002
  00f2:1271  MOV word ptr [0xd0],BX
  00f2:1275  MOV word ptr [0xd2],ES
  00f2:1279  LES SI,[0xcc]
  00f2:127d  MOV SI,word ptr ES:[SI + 0x6]
  00f2:1281  SUB SI,0x2
  00f2:1284  LES BX,[0xd0]
  00f2:1288  LEA BX,[BX + SI]
  00f2:128a  MOV word ptr [0xd4],BX
  00f2:128e  MOV word ptr [0xd6],ES
  00f2:1292  MOV AX,word ptr ES:[BX]
  00f2:1295  CMP AX,0x3e8
  00f2:1298  JC 0x00f2:12a2
  00f2:129a  LES SI,[BP + 0xc]
  00f2:129d  MOV word ptr ES:[SI],AX
  00f2:12a0  JMP 0x00f2:1306
  00f2:12a2  MOV AX,[0xc0]
  00f2:12a5  CMP AX,0x3
  00f2:12a8  JNC 0x00f2:1306
  00f2:12aa  LES BX,[0xd4]
  00f2:12ae  MOV CX,word ptr ES:[BX]
  00f2:12b1  LES BX,[BP + 0x8]
  00f2:12b4  MOV word ptr ES:[BX],CX
  00f2:12b7  SHL AX,0x1
  00f2:12b9  LES BX,[BP + 0x16]
  00f2:12bc  MOV SI,AX
  00f2:12be  MOV AX,word ptr ES:[BX + SI + 0x1c1]
  00f2:12c3  MOV [0xd8],AX
  00f2:12c6  CMP word ptr [0xc0],0x0
  00f2:12cb  JNZ 0x00f2:12d7
  00f2:12cd  LES BX,[BP + 0xc]
  00f2:12d0  MOV word ptr ES:[BX],0x3e8
  00f2:12d5  JMP 0x00f2:1306
  00f2:12d7  LES BX,[BP + 0x16]
  00f2:12da  MOV AX,word ptr ES:[BX + 0x9e]
  00f2:12df  CMP AX,word ptr [0xd8]
  00f2:12e3  JNZ 0x00f2:12ef
  00f2:12e5  LES BX,[BP + 0xc]
  00f2:12e8  MOV word ptr ES:[BX],0x3e9
  00f2:12ed  JMP 0x00f2:1306
  00f2:12ef  LES BX,[BP + 0x16]
  00f2:12f2  MOV AX,word ptr ES:[BX + 0x9e]
  00f2:12f7  DEC AX
  00f2:12f8  CMP AX,word ptr [0xd8]
  00f2:12fc  JNZ 0x00f2:1306
  00f2:12fe  LES BX,[BP + 0xc]
  00f2:1301  MOV word ptr ES:[BX],0x3ea
  00f2:1306  POP BP
  00f2:1307  POP DS
  00f2:1308  RETF 0x12

HELMEN_07_FEB_85_130b:
  00f2:130b  PUSH DS
  00f2:130c  MOV DS,word ptr CS:[0x0]
  00f2:1311  PUSH BP
  00f2:1312  MOV BP,SP
  00f2:1314  MOV AX,word ptr [BP + 0xc]
  00f2:1317  OR AX,word ptr [BP + 0xa]
  00f2:131a  JZ 0x00f2:1383
  00f2:131c  LES BX,[BP + 0xa]
  00f2:131f  LES AX,ES:[BX]
  00f2:1322  MOV [0xdc],AX
  00f2:1325  MOV word ptr [0xde],ES
  00f2:1329  MOV DI,ES
  00f2:132b  OR DI,AX
  00f2:132d  JZ 0x00f2:1383
  00f2:132f  LES BX,[BP + 0xa]
  00f2:1332  MOV AX,word ptr ES:[BX + 0x6]
  00f2:1336  MOV [0xe0],AX
  00f2:1339  SUB AX,0x2
  00f2:133c  MOV [0xe2],AX
  00f2:133f  LES BX,[0xdc]
  00f2:1343  MOV SI,AX
  00f2:1345  LEA AX,[BX + SI]
  00f2:1347  MOV [0xdc],AX
  00f2:134a  MOV word ptr [0xde],ES
  00f2:134e  MOV word ptr [0xda],0x0
  00f2:1354  LES BX,[BP + 0xa]
  00f2:1357  MOV AX,[0xda]
  00f2:135a  CMP word ptr ES:[BX + 0x8],AX
  00f2:135e  JBE 0x00f2:1383
  00f2:1360  LES BX,[0xdc]
  00f2:1364  MOV CX,word ptr ES:[BX]
  00f2:1367  CMP CX,word ptr [BP + 0x8]
  00f2:136a  JZ 0x00f2:1386
  00f2:136c  LES BX,[0xdc]
  00f2:1370  MOV SI,word ptr [0xe0]
  00f2:1374  LEA AX,[BX + SI]
  00f2:1376  MOV [0xdc],AX
  00f2:1379  MOV word ptr [0xde],ES
  00f2:137d  INC word ptr [0xda]
  00f2:1381  JMP 0x00f2:1354
  00f2:1383  MOV AX,0xffff
  00f2:1386  POP BP
  00f2:1387  POP DS
  00f2:1388  RETF 0x6

FUN_00f2_138b:
  00f2:138b  PUSH BP
  00f2:138c  MOV BP,SP
  00f2:138e  LES BX,[BP + 0xa]
  00f2:1391  CMP byte ptr ES:[BX + 0x1b4],0x0
  00f2:1397  JZ 0x00f2:13e8
  00f2:1399  CMP word ptr [BP + 0x8],0x3
  00f2:139d  JBE 0x00f2:13a2
  00f2:139f  JMP 0x00f2:1498
  00f2:13a2  MOV SI,word ptr [BP + 0x8]
  00f2:13a5  SHL SI,0x1
  00f2:13a7  SHL SI,0x1
  00f2:13a9  LES BX,[BP + 0xa]
  00f2:13ac  LES AX,ES:[BX + SI + 0x1b5]
  00f2:13b1  MOV [0xe4],AX
  00f2:13b4  MOV word ptr [0xe6],ES
  00f2:13b8  MOV DI,ES
  00f2:13ba  OR DI,AX
  00f2:13bc  JZ 0x00f2:13e8
  00f2:13be  LES BX,[0xe4]
  00f2:13c2  MOV AX,word ptr ES:[BX + 0x8]
  00f2:13c6  CMP AX,word ptr [BP + 0x6]
  00f2:13c9  JNC 0x00f2:13ce
  00f2:13cb  JMP 0x00f2:1498
  00f2:13ce  MOV SI,word ptr [BP + 0x8]
  00f2:13d1  SHL SI,0x1
  00f2:13d3  LES BX,[BP + 0xa]
  00f2:13d6  MOV AX,word ptr ES:[BX + SI + 0x1c7]
  00f2:13db  MOV [0xe8],AX
  00f2:13de  MOV CL,byte ptr [BP + 0x4]
  00f2:13e1  RCR CL,0x1
  00f2:13e3  JNC 0x00f2:1435
  00f2:13e5  CMP word ptr [BP + 0x6],AX
  00f2:13e8  JNZ 0x00f2:13ed
  00f2:13ea  JMP 0x00f2:1498
  00f2:13ed  LES BX,[0xe4]
  00f2:13f1  MOV AX,[0xe8]
  00f2:13f4  CMP word ptr ES:[BX + 0x8],AX
  00f2:13f8  JBE 0x00f2:1419
  00f2:13fa  LES BX,[BP + 0xa]
  00f2:13fd  LES BX,ES:[BX + 0xa0]
  00f2:1402  PUSH ES
  00f2:1403  PUSH BX
  00f2:1404  MOV BL,0x0
  00f2:1406  PUSH BX
  00f2:1407  PUSH word ptr [BP + 0x8]
  00f2:140a  PUSH AX
  00f2:140b  MOV AX,0x1
  00f2:140e  PUSH AX
  00f2:140f  PUSH AX
  00f2:1410  PUSH AX
  00f2:1411  CALLF 0x01f5:0048
  00f2:1416  MOV [0xec],AX
  00f2:1419  MOV SI,word ptr [BP + 0x8]
  00f2:141c  SHL SI,0x1
  00f2:141e  LES BX,[BP + 0xa]
  00f2:1421  MOV word ptr ES:[BX + SI + 0x1c7],0xffff
  00f2:1428  MOV word ptr [0xea],0x2
  00f2:142e  MOV byte ptr [0x1b0],0xff
  00f2:1433  JMP 0x00f2:1449
  00f2:1435  MOV AX,word ptr [BP + 0x6]
  00f2:1438  CMP AX,word ptr [0xe8]
  00f2:143c  JNZ 0x00f2:1498
  00f2:143e  MOV word ptr [0xea],0x1
  00f2:1444  MOV byte ptr [0x1b0],0x0
  00f2:1449  LES BX,[BP + 0xa]
  00f2:144c  LES BX,ES:[BX + 0xa0]
  00f2:1451  PUSH ES
  00f2:1452  PUSH BX
  00f2:1453  MOV AL,0x0
  00f2:1455  PUSH AX
  00f2:1456  PUSH word ptr [BP + 0x8]
  00f2:1459  PUSH word ptr [BP + 0x6]
  00f2:145c  PUSH word ptr [0xea]
  00f2:1460  MOV AX,0x1
  00f2:1463  PUSH AX
  00f2:1464  PUSH AX
  00f2:1465  CALLF 0x01f5:0048
  00f2:146a  MOV CX,0x2
  00f2:146d  CMP AX,CX
  00f2:146f  JL 0x00f2:1498
  00f2:1471  CMP word ptr [0xea],CX
  00f2:1475  JNZ 0x00f2:1489
  00f2:1477  MOV SI,word ptr [BP + 0x8]
  00f2:147a  SHL SI,0x1
  00f2:147c  MOV AX,word ptr [BP + 0x6]
  00f2:147f  LES BX,[BP + 0xa]
  00f2:1482  MOV word ptr ES:[BX + SI + 0x1c7],AX
  00f2:1487  JMP 0x00f2:1498
  00f2:1489  MOV SI,word ptr [BP + 0x8]
  00f2:148c  SHL SI,0x1
  00f2:148e  LES BX,[BP + 0xa]
  00f2:1491  MOV word ptr ES:[BX + SI + 0x1c7],0xffff
  00f2:1498  POP BP
  00f2:1499  RET 0xa

HELMEN_07_FEB_85_149c:
  00f2:149c  PUSH DS
  00f2:149d  MOV DS,word ptr CS:[0x0]
  00f2:14a2  PUSH BP
  00f2:14a3  MOV BP,SP
  00f2:14a5  LES BX,[BP + 0x8]
  00f2:14a8  PUSH ES
  00f2:14a9  PUSH BX
  00f2:14aa  MOV AX,0xee
  00f2:14ad  PUSH DS
  00f2:14ae  PUSH AX
  00f2:14af  CALL 0x00f2:031a
  00f2:14b2  LES AX,[0xee]
  00f2:14b6  MOV DI,ES
  00f2:14b8  OR DI,AX
  00f2:14ba  JZ 0x00f2:151e
  00f2:14bc  LES BX,[BP + 0x8]
  00f2:14bf  MOV AL,byte ptr ES:[BX + 0x1b4]
  00f2:14c4  RCR AL,0x1
  00f2:14c6  JNC 0x00f2:14ea
  00f2:14c8  LES BX,ES:[BX + 0xa0]
  00f2:14cd  PUSH ES
  00f2:14ce  PUSH BX
  00f2:14cf  MOV AL,0x0
  00f2:14d1  PUSH AX
  00f2:14d2  PUSH AX
  00f2:14d3  MOV AX,0x9
  00f2:14d6  PUSH AX
  00f2:14d7  MOV AX,0x23e
  00f2:14da  PUSH DS
  00f2:14db  PUSH AX
  00f2:14dc  LES BX,[0xee]
  00f2:14e0  PUSH ES
  00f2:14e1  PUSH BX
  00f2:14e2  CALLF 0x01f5:001b
  00f2:14e7  MOV [0x110],AX
  00f2:14ea  LES BX,[BP + 0x8]
  00f2:14ed  LES AX,ES:[BX + 0x1b5]
  00f2:14f2  MOV DI,ES
  00f2:14f4  OR DI,AX
  00f2:14f6  JZ 0x00f2:1502
  00f2:14f8  PUSH ES
  00f2:14f9  PUSH AX
  00f2:14fa  CALLF 0x01fa:0090
  00f2:14ff  MOV [0x110],AX
  00f2:1502  LES AX,[0xee]
  00f2:1506  PUSH ES
  00f2:1507  LES BX,[BP + 0x8]
  00f2:150a  MOV word ptr ES:[BX + 0x1b5],AX
  00f2:150f  POP DX
  00f2:1510  MOV word ptr ES:[BX + 0x1b7],DX
  00f2:1515  MOV word ptr ES:[BX + 0x1c7],0xffff
  00f2:151c  JMP 0x00f2:1532
  00f2:151e  LES AX,[BP + 0x8]
  00f2:1521  PUSH ES
  00f2:1522  PUSH AX
  00f2:1523  MOV CX,0x0
  00f2:1526  PUSH CX
  00f2:1527  MOV BX,AX
  00f2:1529  PUSH word ptr ES:[BX + 0x1c7]
  00f2:152e  PUSH CX
  00f2:152f  CALL 0x00f2:138b
  00f2:1532  MOV AX,0x2
  00f2:1535  MOV [0xf4],AX
  00f2:1538  DEC AX
  00f2:1539  LES BX,[BP + 0x8]
  00f2:153c  MOV CX,word ptr ES:[BX + 0x9e]
  00f2:1541  CMP AX,CX
  00f2:1543  JLE 0x00f2:154b
  00f2:1545  MOV word ptr [0xf6],CX
  00f2:1549  JMP 0x00f2:155b
  00f2:154b  LES BX,[BP + 0x8]
  00f2:154e  MOV AX,word ptr ES:[BX + 0x9e]
  00f2:1553  INC AX
  00f2:1554  SUB AX,word ptr [0xf4]
  00f2:1558  MOV [0xf6],AX
  00f2:155b  LES BX,[BP + 0x8]
  00f2:155e  LEA AX,[BX + 0xb0]
  00f2:1562  MOV [0xfc],AX
  00f2:1565  MOV word ptr [0xfe],ES
  00f2:1569  MOV word ptr [0x102],0x1
  00f2:156f  CMP word ptr [0x102],0x3
  00f2:1574  JC 0x00f2:1579
  00f2:1576  JMP 0x00f2:171f
  00f2:1579  LES BX,[BP + 0x8]
  00f2:157c  PUSH ES
  00f2:157d  PUSH BX
  00f2:157e  MOV AX,0xf8
  00f2:1581  PUSH DS
  00f2:1582  PUSH AX
  00f2:1583  PUSH word ptr [0xf6]
  00f2:1587  CALLF 0x00ee:048d
  00f2:158c  MOV AX,[0xfa]
  00f2:158f  OR AX,word ptr [0xf8]
  00f2:1593  JNZ 0x00f2:15a3
  00f2:1595  MOV AX,0x0
  00f2:1598  MOV DX,AX
  00f2:159a  MOV [0xee],AX
  00f2:159d  MOV word ptr [0xf0],DX
  00f2:15a1  JMP 0x00f2:15b2
  00f2:15a3  LES BX,[0xf8]
  00f2:15a7  LES AX,ES:[BX + 0xa]
  00f2:15ab  MOV [0xee],AX
  00f2:15ae  MOV word ptr [0xf0],ES
  00f2:15b2  MOV SI,word ptr [0x102]
  00f2:15b6  SHL SI,0x1
  00f2:15b8  SHL SI,0x1
  00f2:15ba  LES BX,[BP + 0x8]
  00f2:15bd  LES AX,ES:[BX + SI + 0x1b5]
  00f2:15c2  MOV [0x106],AX
  00f2:15c5  MOV word ptr [0x108],ES
  00f2:15c9  MOV SI,ES
  00f2:15cb  CMP SI,word ptr [0xf0]
  00f2:15cf  JNZ 0x00f2:15d5
  00f2:15d1  CMP AX,word ptr [0xee]
  00f2:15d5  JNZ 0x00f2:15da
  00f2:15d7  JMP 0x00f2:16c2
  00f2:15da  OR SI,AX
  00f2:15dc  JZ 0x00f2:161d
  00f2:15de  MOV SI,word ptr [0x102]
  00f2:15e2  SHL SI,0x1
  00f2:15e4  LES BX,[BP + 0x8]
  00f2:15e7  MOV AX,word ptr ES:[BX + SI + 0x1c7]
  00f2:15ec  MOV [0x10e],AX
  00f2:15ef  LES BX,[0x106]
  00f2:15f3  CMP AX,word ptr ES:[BX + 0x8]
  00f2:15f7  JNC 0x00f2:161d
  00f2:15f9  LES BX,ES:[BX]
  00f2:15fc  PUSH ES
  00f2:15fd  PUSH BX
  00f2:15fe  LES BX,[0x106]
  00f2:1602  MUL word ptr ES:[BX + 0x6]
  00f2:1606  ADD AX,word ptr ES:[BX + 0x4]
  00f2:160a  PUSH AX
  00f2:160b  CALLF 0x01e2:0002
  00f2:1610  MOV word ptr [0x10a],BX
  00f2:1614  MOV word ptr [0x10c],ES
  00f2:1618  MOV word ptr ES:[BX],0x0
  00f2:161d  MOV SI,word ptr [0x102]
  00f2:1621  SHL SI,0x1
  00f2:1623  MOV AX,0xffff
  00f2:1626  LES BX,[BP + 0x8]
  00f2:1629  MOV word ptr ES:[BX + SI + 0x1c7],AX
  00f2:162e  MOV DI,word ptr [0x102]
  00f2:1632  SHL DI,0x1
  00f2:1634  SHL DI,0x1
  00f2:1636  PUSH ES
  00f2:1637  LES CX,[0xee]
  00f2:163b  PUSH ES
  00f2:163c  MOV ES,word ptr [BP + -0x2]
  00f2:163f  MOV word ptr ES:[BX + DI + 0x1b5],CX
  00f2:1644  POP DX
  00f2:1645  MOV word ptr ES:[BX + DI + 0x1b7],DX
  00f2:164a  OR DX,CX
  00f2:164c  POP CX
  00f2:164d  JZ 0x00f2:165b
  00f2:164f  MOV SI,word ptr [0x102]
  00f2:1653  SHL SI,0x1
  00f2:1655  MOV AX,[0xf6]
  00f2:1658  LES BX,[BP + 0x8]
  00f2:165b  MOV word ptr ES:[BX + SI + 0x1c1],AX
  00f2:1660  LES BX,[BP + 0x8]
  00f2:1663  MOV AL,byte ptr ES:[BX + 0x1b4]
  00f2:1668  RCR AL,0x1
  00f2:166a  JNC 0x00f2:16c0
  00f2:166c  MOV word ptr [0x100],0x78
  00f2:1672  PUSH ES
  00f2:1673  PUSH BX
  00f2:1674  LES BX,[0xfc]
  00f2:1678  PUSH ES
  00f2:1679  PUSH BX
  00f2:167a  MOV AX,0x100
  00f2:167d  PUSH DS
  00f2:167e  PUSH AX
  00f2:167f  PUSH word ptr [0xf6]
  00f2:1683  MOV AX,0x104
  00f2:1686  PUSH DS
  00f2:1687  PUSH AX
  00f2:1688  CALLF 0x00f2:01a8
  00f2:168d  LES BX,[BP + 0x8]
  00f2:1690  LES BX,ES:[BX + 0xa0]
  00f2:1695  PUSH ES
  00f2:1696  PUSH BX
  00f2:1697  MOV AX,[0x102]
  00f2:169a  PUSH AX
  00f2:169b  MOV BL,0x0
  00f2:169d  PUSH BX
  00f2:169e  PUSH word ptr [0x100]
  00f2:16a2  LES BX,[0xfc]
  00f2:16a6  PUSH ES
  00f2:16a7  PUSH BX
  00f2:16a8  SHL AX,0x1
  00f2:16aa  SHL AX,0x1
  00f2:16ac  MOV SI,AX
  00f2:16ae  LES BX,[BP + 0x8]
  00f2:16b1  LES BX,ES:[BX + SI + 0x1b5]
  00f2:16b6  PUSH ES
  00f2:16b7  PUSH BX
  00f2:16b8  CALLF 0x01f5:001b
  00f2:16bd  MOV [0x110],AX
  00f2:16c0  JMP 0x00f2:16fb
  00f2:16c2  LES AX,[BP + 0x8]
  00f2:16c5  PUSH ES
  00f2:16c6  PUSH AX
  00f2:16c7  MOV CX,word ptr [0x102]
  00f2:16cb  PUSH CX
  00f2:16cc  SHL CX,0x1
  00f2:16ce  MOV BX,AX
  00f2:16d0  MOV SI,CX
  00f2:16d2  PUSH word ptr ES:[BX + SI + 0x1c7]
  00f2:16d7  MOV AL,0x0
  00f2:16d9  PUSH AX
  00f2:16da  CALL 0x00f2:138b
  00f2:16dd  LES BX,[BP + 0x8]
  00f2:16e0  PUSH ES
  00f2:16e1  PUSH BX
  00f2:16e2  LES BX,[0xfc]
  00f2:16e6  PUSH ES
  00f2:16e7  PUSH BX
  00f2:16e8  MOV AX,0x100
  00f2:16eb  PUSH DS
  00f2:16ec  PUSH AX
  00f2:16ed  PUSH word ptr [0xf6]
  00f2:16f1  MOV AX,0x104
  00f2:16f4  PUSH DS
  00f2:16f5  PUSH AX
  00f2:16f6  CALLF 0x00f2:01a8
  00f2:16fb  MOV AX,[0x102]
  00f2:16fe  CMP AX,0x1
  00f2:1701  JBE 0x00f2:1714
  00f2:1703  LES BX,[BP + 0x8]
  00f2:1706  PUSH ES
  00f2:1707  PUSH BX
  00f2:1708  DEC AX
  00f2:1709  PUSH AX
  00f2:170a  PUSH word ptr [0x104]
  00f2:170e  MOV AL,0xff
  00f2:1710  PUSH AX
  00f2:1711  CALL 0x00f2:138b
  00f2:1714  INC word ptr [0x102]
  00f2:1718  INC word ptr [0xf6]
  00f2:171c  JMP 0x00f2:156f
  00f2:171f  POP BP
  00f2:1720  POP DS
  00f2:1721  RETF 0x4

HELMEN_07_FEB_85_1724:
  00f2:1724  PUSH DS
  00f2:1725  MOV DS,word ptr CS:[0x0]
  00f2:172a  PUSH BP
  00f2:172b  MOV BP,SP
  00f2:172d  MOV word ptr [0x112],0x1
  00f2:1733  MOV AX,[0x112]
  00f2:1736  CMP AX,0x3
  00f2:1739  JNC 0x00f2:179a
  00f2:173b  SHL AX,0x1
  00f2:173d  LES BX,[BP + 0xa]
  00f2:1740  MOV SI,AX
  00f2:1742  MOV CX,word ptr ES:[BX + SI + 0x1c1]
  00f2:1747  CMP CX,word ptr [BP + 0x8]
  00f2:174a  JNZ 0x00f2:1794
  00f2:174c  MOV DI,word ptr [0x112]
  00f2:1750  SHL DI,0x1
  00f2:1752  SHL DI,0x1
  00f2:1754  MOV CX,0x0
  00f2:1757  MOV DX,CX
  00f2:1759  MOV word ptr ES:[BX + DI + 0x1b5],CX
  00f2:175e  MOV word ptr ES:[BX + DI + 0x1b7],DX
  00f2:1763  MOV AX,0xffff
  00f2:1766  MOV word ptr ES:[BX + SI + 0x1c1],AX
  00f2:176b  MOV word ptr ES:[BX + SI + 0x1c7],AX
  00f2:1770  MOV AL,byte ptr ES:[BX + 0x1b4]
  00f2:1775  RCR AL,0x1
  00f2:1777  JNC 0x00f2:1794
  00f2:1779  LES BX,ES:[BX + 0xa0]
  00f2:177e  PUSH ES
  00f2:177f  PUSH BX
  00f2:1780  PUSH word ptr [0x112]
  00f2:1784  MOV AL,0x0
  00f2:1786  PUSH AX
  00f2:1787  PUSH AX
  00f2:1788  PUSH DX
  00f2:1789  PUSH CX
  00f2:178a  PUSH DX
  00f2:178b  PUSH CX
  00f2:178c  CALLF 0x01f5:001b
  00f2:1791  MOV [0x114],AX
  00f2:1794  INC word ptr [0x112]
  00f2:1798  JMP 0x00f2:1733
  00f2:179a  POP BP
  00f2:179b  POP DS
  00f2:179c  RETF 0x6

HELMEN_07_FEB_85_179f:
  00f2:179f  PUSH DS
  00f2:17a0  MOV DS,word ptr CS:[0x0]
  00f2:17a5  PUSH BP
  00f2:17a6  MOV BP,SP
  00f2:17a8  LES BX,[BP + 0xc]
  00f2:17ab  LES AX,ES:[BX + 0x1b5]
  00f2:17b0  MOV [0x116],AX
  00f2:17b3  MOV word ptr [0x118],ES
  00f2:17b7  MOV DI,ES
  00f2:17b9  OR DI,AX
  00f2:17bb  JZ 0x00f2:1820
  00f2:17bd  LES BX,[0x116]
  00f2:17c1  CMP word ptr ES:[BX + 0x8],0x0
  00f2:17c6  JZ 0x00f2:1820
  00f2:17c8  MOV AX,word ptr [BP + 0xa]
  00f2:17cb  CMP AX,0x3ed
  00f2:17ce  JZ 0x00f2:17df
  00f2:17d0  CMP AX,0x3ee
  00f2:17d3  JZ 0x00f2:17df
  00f2:17d5  CMP AX,0x3ef
  00f2:17d8  JZ 0x00f2:17df
  00f2:17da  CMP AX,0x3f0
  00f2:17dd  JNZ 0x00f2:17ef
  00f2:17df  LES BX,[0x116]
  00f2:17e3  PUSH ES
  00f2:17e4  PUSH BX
  00f2:17e5  PUSH word ptr [BP + 0xa]
  00f2:17e8  CALLF 0x00f2:130b
  00f2:17ed  JMP 0x00f2:180a
  00f2:17ef  MOV AX,word ptr [BP + 0xa]
  00f2:17f2  CMP AX,0x3e8
  00f2:17f5  JZ 0x00f2:1801
  00f2:17f7  CMP AX,0x3e9
  00f2:17fa  JZ 0x00f2:1801
  00f2:17fc  CMP AX,0x3ea
  00f2:17ff  JNZ 0x00f2:1820
  00f2:1801  LES BX,[0x116]
  00f2:1805  MOV AX,word ptr ES:[BX + 0x8]
  00f2:1809  DEC AX
  00f2:180a  MOV [0x11a],AX
  00f2:180d  LES BX,[BP + 0xc]
  00f2:1810  PUSH ES
  00f2:1811  PUSH BX
  00f2:1812  MOV AX,0x0
  00f2:1815  PUSH AX
  00f2:1816  PUSH word ptr [0x11a]
  00f2:181a  MOV AL,0xff
  00f2:181c  PUSH AX
  00f2:181d  CALL 0x00f2:138b
  00f2:1820  POP BP
  00f2:1821  POP DS
  00f2:1822  RETF 0x8
