
FUN_00a1_0002:
  00a1:0002  PUSH BP
  00a1:0003  MOV BP,SP
  00a1:0005  SUB SP,0x8
  00a1:0008  LES BX,[BP + 0xc]
  00a1:000b  MOV AL,byte ptr ES:[BX + 0x3]
  00a1:000f  CMP AL,0x1
  00a1:0011  JZ 0x00a1:003c
  00a1:0013  CMP AL,0x2
  00a1:0015  JZ 0x00a1:003c
  00a1:0017  CMP AL,0x3
  00a1:0019  JZ 0x00a1:003c
  00a1:001b  CMP AL,0x4
  00a1:001d  JZ 0x00a1:003c
  00a1:001f  MOV AX,0xfffe
  00a1:0022  MOV word ptr [BP + -0x6],AX
  00a1:0025  MOV CX,0x3a
  00a1:0028  LES BX,[BP + 0x8]
  00a1:002b  MOV word ptr ES:[BX],CX
  00a1:002e  MOV word ptr ES:[BX + 0x2],DS
  00a1:0032  LES BX,[BP + 0x4]
  00a1:0035  MOV word ptr ES:[BX],0x3b
  00a1:003a  JMP 0x00a1:00b3
  00a1:003c  LES BX,[BP + 0xc]
  00a1:003f  MOV AX,word ptr ES:[BX + 0x4]
  00a1:0043  MUL word ptr ES:[BX + 0x6]
  00a1:0047  SHL AX,0x1
  00a1:0049  ADD AX,0xa
  00a1:004c  SUB AX,0x2
  00a1:004f  CMP AX,word ptr ES:[BX + 0x1]
  00a1:0053  JBE 0x00a1:0058
  00a1:0055  JMP 0x00a1:00e9
  00a1:0058  LES BX,[BP + 0xc]
  00a1:005b  MOV AL,byte ptr ES:[BX + 0x3]
  00a1:005f  CMP AL,0x1
  00a1:0061  JZ 0x00a1:0067
  00a1:0063  CMP AL,0x2
  00a1:0065  JNZ 0x00a1:00ba
  00a1:0067  LES BX,[BP + 0xc]
  00a1:006a  MOV AX,word ptr ES:[BX + 0x4]
  00a1:006e  MUL word ptr ES:[BX + 0x6]
  00a1:0072  MOV word ptr [BP + -0x2],AX
  00a1:0075  MOV word ptr [BP + -0x4],0x0
  00a1:007a  MOV AX,word ptr [BP + -0x2]
  00a1:007d  DEC AX
  00a1:007e  MOV CX,word ptr [BP + -0x4]
  00a1:0081  CMP AX,CX
  00a1:0083  JC 0x00a1:00ba
  00a1:0085  SHL CX,0x1
  00a1:0087  LES BX,[BP + 0xc]
  00a1:008a  MOV SI,CX
  00a1:008c  MOV AX,word ptr ES:[BX + SI + 0x8]
  00a1:0090  CMP AL,0x20
  00a1:0092  JC 0x00a1:0098
  00a1:0094  CMP AL,0x7e
  00a1:0096  JBE 0x00a1:00b5
  00a1:0098  MOV AX,0xffff
  00a1:009b  MOV word ptr [BP + -0x6],AX
  00a1:009e  MOV CX,0x75
  00a1:00a1  LES BX,[BP + 0x8]
  00a1:00a4  MOV word ptr ES:[BX],CX
  00a1:00a7  MOV word ptr ES:[BX + 0x2],DS
  00a1:00ab  LES BX,[BP + 0x4]
  00a1:00ae  MOV word ptr ES:[BX],0x31
  00a1:00b3  JMP 0x00a1:0109
  00a1:00b5  INC word ptr [BP + -0x4]
  00a1:00b8  JNZ 0x00a1:007a
  00a1:00ba  LES AX,[BP + 0x10]
  00a1:00bd  MOV DI,ES
  00a1:00bf  OR DI,AX
  00a1:00c1  JZ 0x00a1:0106
  00a1:00c3  MOV BX,AX
  00a1:00c5  MOV CL,byte ptr ES:[BX + 0x3]
  00a1:00c9  CMP CL,0x7
  00a1:00cc  JZ 0x00a1:00d3
  00a1:00ce  CMP CL,0x2
  00a1:00d1  JNZ 0x00a1:0106
  00a1:00d3  LES BX,[BP + 0xc]
  00a1:00d6  MOV AX,word ptr ES:[BX + 0x4]
  00a1:00da  MUL word ptr ES:[BX + 0x6]
  00a1:00de  SHL AX,0x1
  00a1:00e0  ADD AX,0xa
  00a1:00e3  CMP AX,word ptr ES:[BX + 0x1]
  00a1:00e7  JZ 0x00a1:0106
  00a1:00e9  MOV AX,0xfffe
  00a1:00ec  MOV word ptr [BP + -0x6],AX
  00a1:00ef  MOV CX,0x0
  00a1:00f2  LES BX,[BP + 0x8]
  00a1:00f5  MOV word ptr ES:[BX],CX
  00a1:00f8  MOV word ptr ES:[BX + 0x2],DS
  00a1:00fc  LES BX,[BP + 0x4]
  00a1:00ff  MOV word ptr ES:[BX],0x3a
  00a1:0104  JMP 0x00a1:0109
  00a1:0106  MOV AX,0x2
  00a1:0109  MOV SP,BP
  00a1:010b  POP BP
  00a1:010c  RET 0x10

FUN_00a1_010f:
  00a1:010f  PUSH BP
  00a1:0110  MOV BP,SP
  00a1:0112  SUB SP,0xc
  00a1:0115  LES BX,[BP + 0xc]
  00a1:0118  MOV AL,byte ptr ES:[BX + 0x3]
  00a1:011c  OR AL,AL
  00a1:011e  JZ 0x00a1:013f
  00a1:0120  CMP AL,0x1
  00a1:0122  JZ 0x00a1:013f
  00a1:0124  CMP AL,0x2
  00a1:0126  JZ 0x00a1:013f
  00a1:0128  MOV AX,0xa6
  00a1:012b  LES BX,[BP + 0x8]
  00a1:012e  MOV word ptr ES:[BX],AX
  00a1:0131  MOV word ptr ES:[BX + 0x2],DS
  00a1:0135  LES BX,[BP + 0x4]
  00a1:0138  MOV word ptr ES:[BX],0x27
  00a1:013d  JMP 0x00a1:01a2
  00a1:013f  LES BX,[BP + 0xc]
  00a1:0142  PUSH ES
  00a1:0143  PUSH BX
  00a1:0144  MOV AX,0x4
  00a1:0147  PUSH AX
  00a1:0148  CALLF 0x01e2:0002
  00a1:014d  MOV word ptr [BP + -0x4],BX
  00a1:0150  MOV word ptr [BP + -0x2],ES
  00a1:0153  LES AX,[BP + 0xc]
  00a1:0156  PUSH ES
  00a1:0157  PUSH AX
  00a1:0158  MOV BX,AX
  00a1:015a  MOV AX,word ptr ES:[BX + 0x1]
  00a1:015e  DEC AX
  00a1:015f  PUSH AX
  00a1:0160  CALLF 0x01e2:0002
  00a1:0165  MOV word ptr [BP + -0x8],BX
  00a1:0168  MOV word ptr [BP + -0x6],ES
  00a1:016b  MOV AX,word ptr [BP + -0x4]
  00a1:016e  CMP AX,word ptr [BP + -0x8]
  00a1:0171  JNC 0x00a1:01c3
  00a1:0173  LES BX,[BP + -0x4]
  00a1:0176  MOV AL,byte ptr ES:[BX]
  00a1:0179  OR AL,AL
  00a1:017b  JZ 0x00a1:01a7
  00a1:017d  CMP AL,0x1
  00a1:017f  JZ 0x00a1:01a7
  00a1:0181  CMP AL,0x2
  00a1:0183  JZ 0x00a1:01a7
  00a1:0185  CMP AL,0x3
  00a1:0187  JZ 0x00a1:01a7
  00a1:0189  CMP AL,0x4
  00a1:018b  JZ 0x00a1:01a7
  00a1:018d  MOV AX,0xcd
  00a1:0190  LES BX,[BP + 0x8]
  00a1:0193  MOV word ptr ES:[BX],AX
  00a1:0196  MOV word ptr ES:[BX + 0x2],DS
  00a1:019a  LES BX,[BP + 0x4]
  00a1:019d  MOV word ptr ES:[BX],0x2d
  00a1:01a2  MOV AX,0xfffe
  00a1:01a5  JMP 0x00a1:01e6
  00a1:01a7  LES BX,[BP + -0x4]
  00a1:01aa  MOV AL,byte ptr ES:[BX]
  00a1:01ad  MOV byte ptr [BP + -0xb],AL
  00a1:01b0  PUSH ES
  00a1:01b1  PUSH BX
  00a1:01b2  MOV AX,0x4
  00a1:01b5  PUSH AX
  00a1:01b6  CALLF 0x01e2:0002
  00a1:01bb  MOV word ptr [BP + -0x4],BX
  00a1:01be  MOV word ptr [BP + -0x2],ES
  00a1:01c1  JMP 0x00a1:016b
  00a1:01c3  CMP byte ptr [BP + -0xb],0x4
  00a1:01c7  JZ 0x00a1:01e3
  00a1:01c9  MOV AX,0xfa
  00a1:01cc  LES BX,[BP + 0x8]
  00a1:01cf  MOV word ptr ES:[BX],AX
  00a1:01d2  MOV word ptr ES:[BX + 0x2],DS
  00a1:01d6  LES BX,[BP + 0x4]
  00a1:01d9  MOV word ptr ES:[BX],0x3a
  00a1:01de  MOV AX,0xffff
  00a1:01e1  JMP 0x00a1:01e6
  00a1:01e3  MOV AX,0x2
  00a1:01e6  MOV SP,BP
  00a1:01e8  POP BP
  00a1:01e9  RET 0xc

FUN_00a1_01ec:
  00a1:01ec  PUSH BP
  00a1:01ed  MOV BP,SP
  00a1:01ef  PUSH CX
  00a1:01f0  LES BX,[BP + 0xc]
  00a1:01f3  CMP byte ptr ES:[BX + 0x7],0x10
  00a1:01f8  JZ 0x00a1:0227
  00a1:01fa  LES BX,[BP + 0xc]
  00a1:01fd  MOV AL,byte ptr ES:[BX + 0x7]
  00a1:0201  OR AL,AL
  00a1:0203  JZ 0x00a1:0227
  00a1:0205  CMP AL,0x1
  00a1:0207  JZ 0x00a1:0227
  00a1:0209  CMP AL,0x2
  00a1:020b  JZ 0x00a1:0227
  00a1:020d  MOV AX,0x134
  00a1:0210  LES BX,[BP + 0x8]
  00a1:0213  MOV word ptr ES:[BX],AX
  00a1:0216  MOV word ptr ES:[BX + 0x2],DS
  00a1:021a  LES BX,[BP + 0x4]
  00a1:021d  MOV word ptr ES:[BX],0x27
  00a1:0222  MOV AX,0xfffe
  00a1:0225  JMP 0x00a1:022a
  00a1:0227  MOV AX,0x2
  00a1:022a  MOV SP,BP
  00a1:022c  POP BP
  00a1:022d  RET 0xc

FUN_00a1_0230:
  00a1:0230  PUSH BP
  00a1:0231  MOV BP,SP
  00a1:0233  SUB SP,0x12
  00a1:0236  MOV word ptr [BP + -0xa],0x0
  00a1:023b  MOV AX,0x0
  00a1:023e  MOV DX,AX
  00a1:0240  MOV word ptr [BP + -0x4],AX
  00a1:0243  MOV word ptr [BP + -0x2],DX
  00a1:0246  LES BX,[BP + 0xc]
  00a1:0249  PUSH ES
  00a1:024a  PUSH BX
  00a1:024b  PUSH DX
  00a1:024c  PUSH AX
  00a1:024d  MOV AL,0xff
  00a1:024f  PUSH AX
  00a1:0250  CALLF 0x0142:0002
  00a1:0255  MOV word ptr [BP + -0x4],BX
  00a1:0258  MOV word ptr [BP + -0x2],ES
  00a1:025b  MOV AX,ES
  00a1:025d  OR AX,BX
  00a1:025f  JZ 0x00a1:0264
  00a1:0261  JMP 0x00a1:03c2
  00a1:0264  MOV AX,0x15b
  00a1:0267  LES BX,[BP + 0x8]
  00a1:026a  MOV word ptr ES:[BX],AX
  00a1:026d  MOV word ptr ES:[BX + 0x2],DS
  00a1:0271  LES BX,[BP + 0x4]
  00a1:0274  MOV word ptr ES:[BX],0x3a
  00a1:0279  JMP 0x00a1:03b4
  00a1:027c  LES BX,[BP + -0x8]
  00a1:027f  MOV BL,byte ptr ES:[BX]
  00a1:0282  MOV BH,0x0
  00a1:0284  SHL BX,0x1
  00a1:0286  JMP word ptr CS:[BX + 0x28b]
  00a1:0291  LES BX,[BP + 0x10]
  00a1:0294  PUSH ES
  00a1:0295  PUSH BX
  00a1:0296  LES BX,[BP + -0x8]
  00a1:0299  PUSH ES
  00a1:029a  PUSH BX
  00a1:029b  LES BX,[BP + 0x8]
  00a1:029e  PUSH ES
  00a1:029f  PUSH BX
  00a1:02a0  LES BX,[BP + 0x4]
  00a1:02a3  PUSH ES
  00a1:02a4  PUSH BX
  00a1:02a5  CALL 0x00a1:0002
  00a1:02a8  JMP 0x00a1:02d0
  00a1:02aa  LES BX,[BP + -0x8]
  00a1:02ad  PUSH ES
  00a1:02ae  PUSH BX
  00a1:02af  LES BX,[BP + 0x8]
  00a1:02b2  PUSH ES
  00a1:02b3  PUSH BX
  00a1:02b4  LES BX,[BP + 0x4]
  00a1:02b7  PUSH ES
  00a1:02b8  PUSH BX
  00a1:02b9  CALL 0x00a1:010f
  00a1:02bc  JMP 0x00a1:02d0
  00a1:02be  LES BX,[BP + -0x8]
  00a1:02c1  PUSH ES
  00a1:02c2  PUSH BX
  00a1:02c3  LES BX,[BP + 0x8]
  00a1:02c6  PUSH ES
  00a1:02c7  PUSH BX
  00a1:02c8  LES BX,[BP + 0x4]
  00a1:02cb  PUSH ES
  00a1:02cc  PUSH BX
  00a1:02cd  CALL 0x00a1:01ec
  00a1:02d0  MOV word ptr [BP + -0x10],AX
  00a1:02d3  MOV AX,word ptr [BP + -0x10]
  00a1:02d6  CMP AX,-0x1
  00a1:02d9  JG 0x00a1:02de
  00a1:02db  JMP 0x00a1:0406
  00a1:02de  LES BX,[BP + 0xc]
  00a1:02e1  PUSH ES
  00a1:02e2  PUSH BX
  00a1:02e3  LES BX,[BP + -0x4]
  00a1:02e6  PUSH ES
  00a1:02e7  PUSH BX
  00a1:02e8  MOV AL,0xff
  00a1:02ea  PUSH AX
  00a1:02eb  CALLF 0x0142:0002
  00a1:02f0  MOV word ptr [BP + -0xe],BX
  00a1:02f3  MOV word ptr [BP + -0xc],ES
  00a1:02f6  MOV AX,ES
  00a1:02f8  OR AX,BX
  00a1:02fa  JZ 0x00a1:02ff
  00a1:02fc  JMP 0x00a1:03b9
  00a1:02ff  LES AX,[BP + -0x4]
  00a1:0302  MOV word ptr [BP + -0xe],AX
  00a1:0305  MOV word ptr [BP + -0xc],ES
  00a1:0308  MOV CX,0x0
  00a1:030b  MOV DX,CX
  00a1:030d  MOV word ptr [BP + -0x4],CX
  00a1:0310  MOV word ptr [BP + -0x2],DX
  00a1:0313  PUSH ES
  00a1:0314  PUSH AX
  00a1:0315  MOV BX,AX
  00a1:0317  PUSH word ptr ES:[BX + 0x5]
  00a1:031b  CALLF 0x01e2:0002
  00a1:0320  MOV word ptr [BP + -0xe],BX
  00a1:0323  MOV word ptr [BP + -0xc],ES
  00a1:0326  MOV AL,byte ptr ES:[BX + 0x4]
  00a1:032a  MOV byte ptr [BP + -0x11],AL
  00a1:032d  MOV CX,word ptr [BP + -0xa]
  00a1:0330  ADD CX,0x3
  00a1:0333  MOV DX,0x5
  00a1:0336  ADD CX,DX
  00a1:0338  LES BX,[BP + 0xc]
  00a1:033b  CMP CX,word ptr ES:[BX + 0x1]
  00a1:033f  JZ 0x00a1:0399
  00a1:0341  CMP AL,DL
  00a1:0343  JNZ 0x00a1:035c
  00a1:0345  MOV AX,0x23d
  00a1:0348  LES BX,[BP + 0x8]
  00a1:034b  MOV word ptr ES:[BX],AX
  00a1:034e  MOV word ptr ES:[BX + 0x2],DS
  00a1:0352  LES BX,[BP + 0x4]
  00a1:0355  MOV word ptr ES:[BX],0x3c
  00a1:035a  JMP 0x00a1:03b4
  00a1:035c  MOV AL,byte ptr [BP + -0x11]
  00a1:035f  OR AL,AL
  00a1:0361  JZ 0x00a1:0382
  00a1:0363  CMP AL,0x1
  00a1:0365  JZ 0x00a1:0382
  00a1:0367  CMP AL,0x2
  00a1:0369  JZ 0x00a1:0382
  00a1:036b  MOV AX,0x204
  00a1:036e  LES BX,[BP + 0x8]
  00a1:0371  MOV word ptr ES:[BX],AX
  00a1:0374  MOV word ptr ES:[BX + 0x2],DS
  00a1:0378  LES BX,[BP + 0x4]
  00a1:037b  MOV word ptr ES:[BX],0x39
  00a1:0380  JMP 0x00a1:03b4
  00a1:0382  MOV AX,0x279
  00a1:0385  LES BX,[BP + 0x8]
  00a1:0388  MOV word ptr ES:[BX],AX
  00a1:038b  MOV word ptr ES:[BX + 0x2],DS
  00a1:038f  LES BX,[BP + 0x4]
  00a1:0392  MOV word ptr ES:[BX],0x32
  00a1:0397  JMP 0x00a1:03b4
  00a1:0399  CMP byte ptr [BP + -0x11],0x5
  00a1:039d  JZ 0x00a1:03c2
  00a1:039f  MOV AX,0x1cd
  00a1:03a2  LES BX,[BP + 0x8]
  00a1:03a5  MOV word ptr ES:[BX],AX
  00a1:03a8  MOV word ptr ES:[BX + 0x2],DS
  00a1:03ac  LES BX,[BP + 0x4]
  00a1:03af  MOV word ptr ES:[BX],0x37
  00a1:03b4  MOV AX,0xfffd
  00a1:03b7  JMP 0x00a1:0406
  00a1:03b9  LES AX,[BP + -0xe]
  00a1:03bc  MOV word ptr [BP + -0x4],AX
  00a1:03bf  MOV word ptr [BP + -0x2],ES
  00a1:03c2  LES AX,[BP + -0x4]
  00a1:03c5  MOV DI,ES
  00a1:03c7  OR DI,AX
  00a1:03c9  JZ 0x00a1:0403
  00a1:03cb  PUSH ES
  00a1:03cc  PUSH AX
  00a1:03cd  MOV AX,0x4
  00a1:03d0  PUSH AX
  00a1:03d1  CALLF 0x01e2:0002
  00a1:03d6  MOV word ptr [BP + -0x8],BX
  00a1:03d9  MOV word ptr [BP + -0x6],ES
  00a1:03dc  MOV AX,word ptr ES:[BX + 0x1]
  00a1:03e0  ADD word ptr [BP + -0xa],AX
  00a1:03e3  CMP byte ptr ES:[BX],0x2
  00a1:03e7  JA 0x00a1:03ec
  00a1:03e9  JMP 0x00a1:027c
  00a1:03ec  MOV AX,0x195
  00a1:03ef  LES BX,[BP + 0x8]
  00a1:03f2  MOV word ptr ES:[BX],AX
  00a1:03f5  MOV word ptr ES:[BX + 0x2],DS
  00a1:03f9  LES BX,[BP + 0x4]
  00a1:03fc  MOV word ptr ES:[BX],0x38
  00a1:0401  JMP 0x00a1:03b4
  00a1:0403  MOV AX,0x2
  00a1:0406  MOV SP,BP
  00a1:0408  POP BP
  00a1:0409  RET 0x10

DEVAL4_02_APR_84_040c:
  00a1:040c  PUSH DS
  00a1:040d  MOV DS,word ptr CS:[0x0]
  00a1:0412  PUSH BP
  00a1:0413  MOV BP,SP
  00a1:0415  PUSH CX
  00a1:0416  PUSH CX
  00a1:0417  MOV AX,word ptr [BP + 0x12]
  00a1:041a  OR AX,word ptr [BP + 0x10]
  00a1:041d  JNZ 0x00a1:0436
  00a1:041f  MOV AX,0x2ab
  00a1:0422  LES BX,[BP + 0xc]
  00a1:0425  MOV word ptr ES:[BX],AX
  00a1:0428  MOV word ptr ES:[BX + 0x2],DS
  00a1:042c  LES BX,[BP + 0x8]
  00a1:042f  MOV word ptr ES:[BX],0xe
  00a1:0434  JMP 0x00a1:0458
  00a1:0436  LES BX,[BP + 0x10]
  00a1:0439  MOV AL,byte ptr ES:[BX]
  00a1:043c  MOV byte ptr [BP + -0x3],AL
  00a1:043f  CMP AL,0x3
  00a1:0441  JBE 0x00a1:045d
  00a1:0443  MOV AX,0x2b9
  00a1:0446  LES BX,[BP + 0xc]
  00a1:0449  MOV word ptr ES:[BX],AX
  00a1:044c  MOV word ptr ES:[BX + 0x2],DS
  00a1:0450  LES BX,[BP + 0x8]
  00a1:0453  MOV word ptr ES:[BX],0x1a
  00a1:0458  MOV AX,0xfffd
  00a1:045b  JMP 0x00a1:04cf
  00a1:045d  MOV BL,byte ptr [BP + -0x3]
  00a1:0460  MOV BH,0x0
  00a1:0462  SHL BX,0x1
  00a1:0464  JMP word ptr CS:[BX + 0x469]
  00a1:0471  LES BX,[BP + 0x14]
  00a1:0474  PUSH ES
  00a1:0475  PUSH BX
  00a1:0476  LES BX,[BP + 0x10]
  00a1:0479  PUSH ES
  00a1:047a  PUSH BX
  00a1:047b  LES BX,[BP + 0xc]
  00a1:047e  PUSH ES
  00a1:047f  PUSH BX
  00a1:0480  LES BX,[BP + 0x8]
  00a1:0483  PUSH ES
  00a1:0484  PUSH BX
  00a1:0485  CALL 0x00a1:0002
  00a1:0488  JMP 0x00a1:04c9
  00a1:048a  LES BX,[BP + 0x10]
  00a1:048d  PUSH ES
  00a1:048e  PUSH BX
  00a1:048f  LES BX,[BP + 0xc]
  00a1:0492  PUSH ES
  00a1:0493  PUSH BX
  00a1:0494  LES BX,[BP + 0x8]
  00a1:0497  PUSH ES
  00a1:0498  PUSH BX
  00a1:0499  CALL 0x00a1:010f
  00a1:049c  JMP 0x00a1:04c9
  00a1:049e  LES BX,[BP + 0x10]
  00a1:04a1  PUSH ES
  00a1:04a2  PUSH BX
  00a1:04a3  LES BX,[BP + 0xc]
  00a1:04a6  PUSH ES
  00a1:04a7  PUSH BX
  00a1:04a8  LES BX,[BP + 0x8]
  00a1:04ab  PUSH ES
  00a1:04ac  PUSH BX
  00a1:04ad  CALL 0x00a1:01ec
  00a1:04b0  JMP 0x00a1:04c9
  00a1:04b2  LES BX,[BP + 0x14]
  00a1:04b5  PUSH ES
  00a1:04b6  PUSH BX
  00a1:04b7  LES BX,[BP + 0x10]
  00a1:04ba  PUSH ES
  00a1:04bb  PUSH BX
  00a1:04bc  LES BX,[BP + 0xc]
  00a1:04bf  PUSH ES
  00a1:04c0  PUSH BX
  00a1:04c1  LES BX,[BP + 0x8]
  00a1:04c4  PUSH ES
  00a1:04c5  PUSH BX
  00a1:04c6  CALL 0x00a1:0230
  00a1:04c9  MOV word ptr [BP + -0x2],AX
  00a1:04cc  MOV AX,word ptr [BP + -0x2]
  00a1:04cf  MOV SP,BP
  00a1:04d1  POP BP
  00a1:04d2  POP DS
  00a1:04d3  RETF 0x10
