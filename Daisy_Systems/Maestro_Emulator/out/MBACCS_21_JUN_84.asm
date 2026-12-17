
FUN_00de_0002:
  00de:0002  PUSH BP
  00de:0003  MOV BP,SP
  00de:0005  MOV AX,0x0
  00de:0008  MOV DX,AX
  00de:000a  LES BX,[BP + 0x4]
  00de:000d  MOV word ptr ES:[BX],AX
  00de:0010  MOV word ptr ES:[BX + 0x2],DX
  00de:0014  MOV AX,0xffff
  00de:0017  CMP word ptr [BP + 0xa],AX
  00de:001a  JNZ 0x00de:0021
  00de:001c  CMP word ptr [BP + 0x8],AX
  00de:001f  JZ 0x00de:007c
  00de:0021  LES BX,[BP + 0xc]
  00de:0024  MOV AX,word ptr ES:[BX + 0x4]
  00de:0028  CMP AX,word ptr [BP + 0xa]
  00de:002b  JBE 0x00de:004f
  00de:002d  LES BX,[BP + 0xc]
  00de:0030  LES BX,ES:[BX + 0x6]
  00de:0034  MOV word ptr [0x0],BX
  00de:0038  MOV word ptr [0x2],ES
  00de:003c  MOV AX,word ptr [BP + 0xa]
  00de:003f  MOV CX,0x12
  00de:0042  MUL CX
  00de:0044  MOV SI,AX
  00de:0046  MOV AX,word ptr ES:[BX + SI + 0x2]
  00de:004a  CMP AX,word ptr [BP + 0x8]
  00de:004d  JA 0x00de:0054
  00de:004f  MOV AX,0xfdee
  00de:0052  JMP 0x00de:007f
  00de:0054  MOV AX,word ptr [BP + 0xa]
  00de:0057  MOV CX,0x12
  00de:005a  MUL CX
  00de:005c  MOV SI,AX
  00de:005e  LES BX,[0x0]
  00de:0062  LES BX,ES:[BX + SI + 0x8]
  00de:0066  PUSH ES
  00de:0067  PUSH BX
  00de:0068  PUSH word ptr [BP + 0x8]
  00de:006b  CALLF 0x01e2:0002
  00de:0070  PUSH ES
  00de:0071  LES SI,[BP + 0x4]
  00de:0074  MOV word ptr ES:[SI],BX
  00de:0077  POP DX
  00de:0078  MOV word ptr ES:[SI + 0x2],DX
  00de:007c  MOV AX,0x2
  00de:007f  POP BP
  00de:0080  RET 0xc

FUN_00de_0083:
  00de:0083  PUSH BP
  00de:0084  MOV BP,SP
  00de:0086  LES BX,[BP + 0x8]
  00de:0089  MOV byte ptr ES:[BX],0x0
  00de:008d  MOV AX,0x0
  00de:0090  MOV DX,AX
  00de:0092  LES BX,[BP + 0x4]
  00de:0095  MOV word ptr ES:[BX],AX
  00de:0098  MOV word ptr ES:[BX + 0x2],DX
  00de:009c  MOV AX,word ptr [BP + 0xe]
  00de:009f  OR AX,word ptr [BP + 0xc]
  00de:00a2  JZ 0x00de:0114
  00de:00a4  LES BX,[BP + 0xc]
  00de:00a7  PUSH ES
  00de:00a8  PUSH BX
  00de:00a9  MOV AX,0x18
  00de:00ac  PUSH AX
  00de:00ad  CALLF 0x01e2:0002
  00de:00b2  MOV word ptr [0x6],BX
  00de:00b6  MOV word ptr [0x8],ES
  00de:00ba  MOV AL,byte ptr ES:[BX]
  00de:00bd  MOV AH,0x0
  00de:00bf  MOV [0xa],AX
  00de:00c2  PUSH ES
  00de:00c3  PUSH BX
  00de:00c4  INC AX
  00de:00c5  PUSH AX
  00de:00c6  CALLF 0x01e2:0002
  00de:00cb  MOV word ptr [0x6],BX
  00de:00cf  MOV word ptr [0x8],ES
  00de:00d3  MOV AX,[0xa]
  00de:00d6  ADD AX,0x18
  00de:00d9  ADD AX,0x2
  00de:00dc  MOV CL,byte ptr ES:[BX]
  00de:00df  MOV CH,0x0
  00de:00e1  SHL CX,0x1
  00de:00e3  SHL CX,0x1
  00de:00e5  ADD AX,CX
  00de:00e7  LES BX,[BP + 0xc]
  00de:00ea  CMP AX,word ptr ES:[BX]
  00de:00ed  JBE 0x00de:00f4
  00de:00ef  MOV AX,0xfded
  00de:00f2  JMP 0x00de:0117
  00de:00f4  LES BX,[0x6]
  00de:00f8  MOV AL,byte ptr ES:[BX]
  00de:00fb  LES SI,[BP + 0x8]
  00de:00fe  MOV byte ptr ES:[SI],AL
  00de:0101  LES BX,[0x6]
  00de:0105  LEA AX,[BX + 0x1]
  00de:0108  PUSH ES
  00de:0109  LES BX,[BP + 0x4]
  00de:010c  MOV word ptr ES:[BX],AX
  00de:010f  POP DX
  00de:0110  MOV word ptr ES:[BX + 0x2],DX
  00de:0114  MOV AX,0x2
  00de:0117  POP BP
  00de:0118  RET 0xc

MBACCS_21_JUN_84_011b:
  00de:011b  PUSH DS
  00de:011c  MOV DS,word ptr CS:[0x0]
  00de:0121  PUSH BP
  00de:0122  MOV BP,SP
  00de:0124  MOV AX,0x0
  00de:0127  MOV DX,AX
  00de:0129  LES BX,[BP + 0x10]
  00de:012c  MOV word ptr ES:[BX],AX
  00de:012f  MOV word ptr ES:[BX + 0x2],DX
  00de:0133  LES SI,[BP + 0xc]
  00de:0136  MOV byte ptr ES:[SI],0x0
  00de:013a  LES BX,[BP + 0x8]
  00de:013d  MOV word ptr ES:[BX],AX
  00de:0140  MOV word ptr ES:[BX + 0x2],DX
  00de:0144  LES BX,[BP + 0x18]
  00de:0147  PUSH ES
  00de:0148  PUSH BX
  00de:0149  PUSH word ptr [BP + 0x16]
  00de:014c  PUSH word ptr [BP + 0x14]
  00de:014f  LES BX,[BP + 0x10]
  00de:0152  PUSH ES
  00de:0153  PUSH BX
  00de:0154  CALL 0x00de:0002
  00de:0157  MOV [0xe],AX
  00de:015a  CMP AX,-0x1
  00de:015d  JLE 0x00de:0177
  00de:015f  LES BX,[BP + 0x10]
  00de:0162  LES BX,ES:[BX]
  00de:0165  PUSH ES
  00de:0166  PUSH BX
  00de:0167  LES BX,[BP + 0xc]
  00de:016a  PUSH ES
  00de:016b  PUSH BX
  00de:016c  LES BX,[BP + 0x8]
  00de:016f  PUSH ES
  00de:0170  PUSH BX
  00de:0171  CALL 0x00de:0083
  00de:0174  MOV [0xe],AX
  00de:0177  POP BP
  00de:0178  POP DS
  00de:0179  RETF 0x14

FUN_00de_017c:
  00de:017c  PUSH BP
  00de:017d  MOV BP,SP
  00de:017f  MOV AX,word ptr [BP + 0xe]
  00de:0182  CMP AX,word ptr [BP + 0x8]
  00de:0185  JC 0x00de:018a
  00de:0187  MOV AX,word ptr [BP + 0x8]
  00de:018a  MOV [0x10],AX
  00de:018d  LES SI,[BP + 0x4]
  00de:0190  PUSH ES
  00de:0191  LES DI,[BP + 0xa]
  00de:0194  MOV CX,word ptr [0x10]
  00de:0198  PUSH DS
  00de:0199  MOV DS,word ptr [BP + -0x2]
  00de:019c  CLD
  00de:019d  MOV DX,CX
  00de:019f  JCXZ 0x00de:01a7
  00de:01a1  CMPSB.REPE ES:DI,SI
  00de:01a3  JZ 0x00de:019d
  00de:01a5  SUB DX,CX
  00de:01a7  DEC DX
  00de:01a8  POP DS
  00de:01a9  MOV word ptr [0x12],DX
  00de:01ad  CMP DX,-0x1
  00de:01b0  POP CX
  00de:01b1  JZ 0x00de:01c3
  00de:01b3  MOV SI,DX
  00de:01b5  LES BX,[BP + 0xa]
  00de:01b8  MOV AL,byte ptr ES:[BX + SI]
  00de:01bb  LES BX,[BP + 0x4]
  00de:01be  CMP AL,byte ptr ES:[BX + SI]
  00de:01c1  JMP 0x00de:01d5
  00de:01c3  MOV AX,word ptr [BP + 0xe]
  00de:01c6  CMP AX,word ptr [BP + 0x8]
  00de:01c9  JNZ 0x00de:01cf
  00de:01cb  MOV AL,0x1
  00de:01cd  JMP 0x00de:01dd
  00de:01cf  MOV AX,word ptr [BP + 0xe]
  00de:01d2  CMP AX,word ptr [BP + 0x8]
  00de:01d5  JNC 0x00de:01db
  00de:01d7  MOV AL,0x0
  00de:01d9  JMP 0x00de:01dd
  00de:01db  MOV AL,0x2
  00de:01dd  POP BP
  00de:01de  RET 0xc

FUN_00de_01e1:
  00de:01e1  PUSH BP
  00de:01e2  MOV BP,SP
  00de:01e4  MOV AX,0x0
  00de:01e7  MOV DX,AX
  00de:01e9  LES BX,[BP + 0x6]
  00de:01ec  MOV word ptr ES:[BX],AX
  00de:01ef  MOV word ptr ES:[BX + 0x2],DX
  00de:01f3  MOV AX,0xffff
  00de:01f6  LES BX,[BP + 0xa]
  00de:01f9  MOV word ptr ES:[BX],AX
  00de:01fc  MOV word ptr ES:[BX + 0x2],AX
  00de:0200  LES BX,[BP + 0x12]
  00de:0203  LEA AX,[BX + 0x14]
  00de:0206  MOV [0x14],AX
  00de:0209  MOV word ptr [0x16],ES
  00de:020d  MOV byte ptr [0xae],0x0
  00de:0212  LES BX,[0x14]
  00de:0216  MOV AX,word ptr ES:[BX]
  00de:0219  MOV CX,0xffff
  00de:021c  CMP AX,CX
  00de:021e  JZ 0x00de:0226
  00de:0220  MOV DX,word ptr ES:[BX + 0x2]
  00de:0224  CMP DX,CX
  00de:0226  JNZ 0x00de:022b
  00de:0228  JMP 0x00de:02c2
  00de:022b  CMP byte ptr [0xae],0x0
  00de:0230  JZ 0x00de:0235
  00de:0232  JMP 0x00de:02c2
  00de:0235  LES BX,[BP + 0x16]
  00de:0238  PUSH ES
  00de:0239  PUSH BX
  00de:023a  PUSH AX
  00de:023b  PUSH DX
  00de:023c  MOV AX,0x18
  00de:023f  PUSH DS
  00de:0240  PUSH AX
  00de:0241  CALL 0x00de:0002
  00de:0244  MOV [0x20],AX
  00de:0247  CMP AX,-0x1
  00de:024a  JLE 0x00de:0278
  00de:024c  LES BX,[0x18]
  00de:0250  PUSH ES
  00de:0251  PUSH BX
  00de:0252  MOV AX,0x18
  00de:0255  PUSH AX
  00de:0256  CALLF 0x01e2:0002
  00de:025b  MOV word ptr [0x1c],BX
  00de:025f  MOV word ptr [0x1e],ES
  00de:0263  MOV AL,byte ptr ES:[BX]
  00de:0266  MOV AH,0x0
  00de:0268  ADD AX,0x18
  00de:026b  INC AX
  00de:026c  LES BX,[0x18]
  00de:0270  CMP AX,word ptr ES:[BX]
  00de:0273  JBE 0x00de:027a
  00de:0275  MOV AX,0xfded
  00de:0278  JMP 0x00de:02ed
  00de:027a  LES BX,[0x1c]
  00de:027e  MOV AL,byte ptr ES:[BX]
  00de:0281  MOV AH,0x0
  00de:0283  PUSH AX
  00de:0284  LEA AX,[BX + 0x1]
  00de:0287  PUSH ES
  00de:0288  PUSH AX
  00de:0289  LES BX,[BP + 0xe]
  00de:028c  MOV AL,byte ptr ES:[BX]
  00de:028f  MOV AH,0x0
  00de:0291  PUSH AX
  00de:0292  LEA AX,[BX + 0x1]
  00de:0295  PUSH ES
  00de:0296  PUSH AX
  00de:0297  CALL 0x00de:017c
  00de:029a  MOV [0xae],AL
  00de:029d  OR AL,AL
  00de:029f  JNZ 0x00de:02bf
  00de:02a1  LES AX,[0x18]
  00de:02a5  PUSH ES
  00de:02a6  LES BX,[BP + 0x6]
  00de:02a9  MOV word ptr ES:[BX],AX
  00de:02ac  POP DX
  00de:02ad  MOV word ptr ES:[BX + 0x2],DX
  00de:02b1  MOV BX,AX
  00de:02b3  MOV DX,ES
  00de:02b5  LEA AX,[BX + 0x10]
  00de:02b8  MOV [0x14],AX
  00de:02bb  MOV word ptr [0x16],ES
  00de:02bf  JMP 0x00de:0212
  00de:02c2  CMP byte ptr [0xae],0x1
  00de:02c7  JZ 0x00de:02cf
  00de:02c9  CMP byte ptr [BP + 0x4],0x0
  00de:02cd  JNZ 0x00de:02ea
  00de:02cf  LES BX,[0x14]
  00de:02d3  MOV AX,word ptr ES:[BX]
  00de:02d6  LES SI,[BP + 0xa]
  00de:02d9  MOV word ptr ES:[SI],AX
  00de:02dc  PUSH ES
  00de:02dd  LES BX,[0x14]
  00de:02e1  MOV AX,word ptr ES:[BX + 0x2]
  00de:02e5  POP ES
  00de:02e6  MOV word ptr ES:[SI + 0x2],AX
  00de:02ea  MOV AX,0x2
  00de:02ed  POP BP
  00de:02ee  RET 0x16

MBACCS_21_JUN_84_02f1:
  00de:02f1  PUSH DS
  00de:02f2  MOV DS,word ptr CS:[0x0]
  00de:02f7  PUSH BP
  00de:02f8  MOV BP,SP
  00de:02fa  LES BX,[BP + 0xc]
  00de:02fd  LES AX,ES:[BX + 0x28]
  00de:0301  MOV [0x2a],AX
  00de:0304  MOV word ptr [0x2c],ES
  00de:0308  LES BX,[BP + 0xc]
  00de:030b  LES AX,ES:[BX + 0x2c]
  00de:030f  MOV [0x2e],AX
  00de:0312  MOV word ptr [0x30],ES
  00de:0316  LES BX,[BP + 0xc]
  00de:0319  PUSH ES
  00de:031a  PUSH BX
  00de:031b  LES BX,[0x2a]
  00de:031f  PUSH word ptr ES:[BX + 0x4]
  00de:0323  PUSH word ptr ES:[BX + 0x6]
  00de:0327  MOV AX,0x22
  00de:032a  PUSH DS
  00de:032b  PUSH AX
  00de:032c  CALL 0x00de:0002
  00de:032f  MOV [0x32],AX
  00de:0332  CMP AX,-0x1
  00de:0335  JLE 0x00de:038e
  00de:0337  MOV AX,[0x24]
  00de:033a  OR AX,word ptr [0x22]
  00de:033e  JNZ 0x00de:0365
  00de:0340  LES BX,[0x2a]
  00de:0344  CMP word ptr ES:[BX + 0xa],0x0
  00de:0349  JNZ 0x00de:035b
  00de:034b  LES BX,[0x2e]
  00de:034f  CMP byte ptr ES:[BX + 0x1],0x0
  00de:0354  JNZ 0x00de:038b
  00de:0356  MOV AX,0xfdec
  00de:0359  JMP 0x00de:038e
  00de:035b  LES BX,[0x2a]
  00de:035f  DEC word ptr ES:[BX + 0xa]
  00de:0363  JMP 0x00de:038b
  00de:0365  LES BX,[0x22]
  00de:0369  LEA BX,[BX + 0xc]
  00de:036c  MOV word ptr [0x26],BX
  00de:0370  MOV word ptr [0x28],ES
  00de:0374  MOV AX,word ptr ES:[BX]
  00de:0377  LES SI,[BP + 0x8]
  00de:037a  MOV word ptr ES:[SI],AX
  00de:037d  PUSH ES
  00de:037e  LES BX,[0x26]
  00de:0382  MOV AX,word ptr ES:[BX + 0x2]
  00de:0386  POP ES
  00de:0387  MOV word ptr ES:[SI + 0x2],AX
  00de:038b  MOV AX,0x2
  00de:038e  POP BP
  00de:038f  POP DS
  00de:0390  RETF 0x8

MBACCS_21_JUN_84_0393:
  00de:0393  PUSH DS
  00de:0394  MOV DS,word ptr CS:[0x0]
  00de:0399  PUSH BP
  00de:039a  MOV BP,SP
  00de:039c  LES BX,[BP + 0x10]
  00de:039f  LES AX,ES:[BX + 0x28]
  00de:03a3  MOV [0x3c],AX
  00de:03a6  MOV word ptr [0x3e],ES
  00de:03aa  LES BX,[BP + 0x10]
  00de:03ad  LES AX,ES:[BX + 0x2c]
  00de:03b1  MOV [0x40],AX
  00de:03b4  MOV word ptr [0x42],ES
  00de:03b8  LES BX,[BP + 0x10]
  00de:03bb  PUSH ES
  00de:03bc  PUSH BX
  00de:03bd  LES BX,[0x3c]
  00de:03c1  PUSH word ptr ES:[BX + 0x4]
  00de:03c5  PUSH word ptr ES:[BX + 0x6]
  00de:03c9  MOV AX,0x34
  00de:03cc  PUSH DS
  00de:03cd  PUSH AX
  00de:03ce  CALL 0x00de:0002
  00de:03d1  MOV [0x48],AX
  00de:03d4  CMP AX,-0x1
  00de:03d7  JLE 0x00de:0446
  00de:03d9  MOV AX,[0x36]
  00de:03dc  OR AX,word ptr [0x34]
  00de:03e0  JZ 0x00de:0424
  00de:03e2  LES BX,[BP + 0x10]
  00de:03e5  PUSH ES
  00de:03e6  PUSH BX
  00de:03e7  LES BX,[0x34]
  00de:03eb  PUSH ES
  00de:03ec  PUSH BX
  00de:03ed  LES BX,[BP + 0xc]
  00de:03f0  PUSH ES
  00de:03f1  PUSH BX
  00de:03f2  MOV AX,0x38
  00de:03f5  PUSH DS
  00de:03f6  PUSH AX
  00de:03f7  MOV AX,0x44
  00de:03fa  PUSH DS
  00de:03fb  PUSH AX
  00de:03fc  MOV AL,0xff
  00de:03fe  PUSH AX
  00de:03ff  CALL 0x00de:01e1
  00de:0402  MOV [0x48],AX
  00de:0405  CMP AX,-0x1
  00de:0408  JLE 0x00de:0446
  00de:040a  MOV AX,0xffff
  00de:040d  CMP word ptr [0x38],AX
  00de:0411  JNZ 0x00de:0433
  00de:0413  CMP word ptr [0x3a],AX
  00de:0417  JNZ 0x00de:0433
  00de:0419  LES BX,[0x40]
  00de:041d  CMP byte ptr ES:[BX + 0x1],0x0
  00de:0422  JNZ 0x00de:0429
  00de:0424  MOV AX,0xfdec
  00de:0427  JMP 0x00de:0446
  00de:0429  LES BX,[0x3c]
  00de:042d  INC word ptr ES:[BX + 0xa]
  00de:0431  JMP 0x00de:0443
  00de:0433  MOV AX,[0x38]
  00de:0436  LES BX,[BP + 0x8]
  00de:0439  MOV word ptr ES:[BX],AX
  00de:043c  MOV AX,[0x3a]
  00de:043f  MOV word ptr ES:[BX + 0x2],AX
  00de:0443  MOV AX,0x2
  00de:0446  POP BP
  00de:0447  POP DS
  00de:0448  RETF 0xc

MBACCS_21_JUN_84_044b:
  00de:044b  PUSH DS
  00de:044c  MOV DS,word ptr CS:[0x0]
  00de:0451  PUSH BP
  00de:0452  MOV BP,SP
  00de:0454  LES BX,[BP + 0x10]
  00de:0457  LES AX,ES:[BX + 0x28]
  00de:045b  MOV [0x56],AX
  00de:045e  MOV word ptr [0x58],ES
  00de:0462  LES BX,[BP + 0x10]
  00de:0465  LES AX,ES:[BX + 0x2c]
  00de:0469  MOV [0x5a],AX
  00de:046c  MOV word ptr [0x5c],ES
  00de:0470  LES BX,[BP + 0x10]
  00de:0473  PUSH ES
  00de:0474  PUSH BX
  00de:0475  LES BX,[0x56]
  00de:0479  PUSH word ptr ES:[BX + 0x4]
  00de:047d  PUSH word ptr ES:[BX + 0x6]
  00de:0481  MOV AX,0x4a
  00de:0484  PUSH DS
  00de:0485  PUSH AX
  00de:0486  CALL 0x00de:0002
  00de:0489  MOV [0x62],AX
  00de:048c  CMP AX,-0x1
  00de:048f  JLE 0x00de:04cd
  00de:0491  MOV AX,word ptr [BP + 0xe]
  00de:0494  OR AX,word ptr [BP + 0xc]
  00de:0497  JNZ 0x00de:04cf
  00de:0499  LES BX,[0x4a]
  00de:049d  LEA SI,[BX + 0x10]
  00de:04a0  MOV DI,0x4e
  00de:04a3  MOV CX,0x4
  00de:04a6  PUSH DS
  00de:04a7  PUSH ES
  00de:04a8  MOV ES,word ptr [BP + -0x2]
  00de:04ab  POP DS
  00de:04ac  CLD
  00de:04ad  MOVSB.REP ES:DI,SI
  00de:04af  POP DS
  00de:04b0  MOV AX,0xffff
  00de:04b3  CMP word ptr [0x4e],AX
  00de:04b7  JNZ 0x00de:0528
  00de:04b9  CMP word ptr [0x50],AX
  00de:04bd  JNZ 0x00de:0528
  00de:04bf  LES BX,[0x5a]
  00de:04c3  CMP byte ptr ES:[BX + 0x1],0x0
  00de:04c8  JNZ 0x00de:0538
  00de:04ca  MOV AX,0xfdec
  00de:04cd  JMP 0x00de:053b
  00de:04cf  LES BX,[0x4a]
  00de:04d3  LEA BX,[BX + 0xc]
  00de:04d6  MOV word ptr [0x52],BX
  00de:04da  MOV word ptr [0x54],ES
  00de:04de  LES BX,[BP + 0x10]
  00de:04e1  PUSH ES
  00de:04e2  PUSH BX
  00de:04e3  LES BX,[0x52]
  00de:04e7  PUSH word ptr ES:[BX]
  00de:04ea  PUSH word ptr ES:[BX + 0x2]
  00de:04ee  MOV AX,0x4a
  00de:04f1  PUSH DS
  00de:04f2  PUSH AX
  00de:04f3  CALL 0x00de:0002
  00de:04f6  MOV [0x62],AX
  00de:04f9  CMP AX,-0x1
  00de:04fc  JLE 0x00de:053b
  00de:04fe  LES BX,[BP + 0x10]
  00de:0501  PUSH ES
  00de:0502  PUSH BX
  00de:0503  LES BX,[0x4a]
  00de:0507  PUSH ES
  00de:0508  PUSH BX
  00de:0509  LES BX,[BP + 0xc]
  00de:050c  PUSH ES
  00de:050d  PUSH BX
  00de:050e  MOV AX,0x4e
  00de:0511  PUSH DS
  00de:0512  PUSH AX
  00de:0513  MOV AX,0x5e
  00de:0516  PUSH DS
  00de:0517  PUSH AX
  00de:0518  MOV AL,0xff
  00de:051a  PUSH AX
  00de:051b  CALL 0x00de:01e1
  00de:051e  MOV [0x62],AX
  00de:0521  CMP AX,-0x1
  00de:0524  JG 0x00de:04b0
  00de:0526  JMP 0x00de:053b
  00de:0528  MOV AX,[0x4e]
  00de:052b  LES BX,[BP + 0x8]
  00de:052e  MOV word ptr ES:[BX],AX
  00de:0531  MOV AX,[0x50]
  00de:0534  MOV word ptr ES:[BX + 0x2],AX
  00de:0538  MOV AX,0x2
  00de:053b  POP BP
  00de:053c  POP DS
  00de:053d  RETF 0xc

MBACCS_21_JUN_84_0540:
  00de:0540  PUSH DS
  00de:0541  MOV DS,word ptr CS:[0x0]
  00de:0546  PUSH BP
  00de:0547  MOV BP,SP
  00de:0549  LES BX,[BP + 0x10]
  00de:054c  LES AX,ES:[BX + 0x28]
  00de:0550  MOV [0x74],AX
  00de:0553  MOV word ptr [0x76],ES
  00de:0557  LES BX,[BP + 0x10]
  00de:055a  LES AX,ES:[BX + 0x2c]
  00de:055e  MOV [0x78],AX
  00de:0561  MOV word ptr [0x7a],ES
  00de:0565  LES BX,[BP + 0x10]
  00de:0568  MOV AX,word ptr ES:[BX + 0x30]
  00de:056c  MOV [0x6c],AX
  00de:056f  MOV AX,word ptr ES:[BX + 0x32]
  00de:0573  MOV [0x6e],AX
  00de:0576  LES AX,[BP + 0xc]
  00de:0579  MOV DI,ES
  00de:057b  OR DI,AX
  00de:057d  JZ 0x00de:059b
  00de:057f  MOV BX,AX
  00de:0581  MOV CL,byte ptr ES:[BX]
  00de:0584  MOV byte ptr [0xaf],CL
  00de:0588  OR CL,CL
  00de:058a  JZ 0x00de:059b
  00de:058c  LEA AX,[BX + 0x1]
  00de:058f  MOV [0x70],AX
  00de:0592  MOV word ptr [0x72],ES
  00de:0596  CMP byte ptr [0xaf],0x0
  00de:059b  JNZ 0x00de:05a0
  00de:059d  JMP 0x00de:064a
  00de:05a0  LES BX,[BP + 0x10]
  00de:05a3  PUSH ES
  00de:05a4  PUSH BX
  00de:05a5  PUSH word ptr [0x6c]
  00de:05a9  PUSH word ptr [0x6e]
  00de:05ad  MOV AX,0x64
  00de:05b0  PUSH DS
  00de:05b1  PUSH AX
  00de:05b2  CALL 0x00de:0002
  00de:05b5  MOV [0x80],AX
  00de:05b8  CMP AX,-0x1
  00de:05bb  JLE 0x00de:0603
  00de:05bd  LES BX,[BP + 0x10]
  00de:05c0  PUSH ES
  00de:05c1  PUSH BX
  00de:05c2  LES BX,[0x64]
  00de:05c6  PUSH ES
  00de:05c7  PUSH BX
  00de:05c8  LES BX,[0x70]
  00de:05cc  PUSH ES
  00de:05cd  PUSH BX
  00de:05ce  MOV AX,0x68
  00de:05d1  PUSH DS
  00de:05d2  PUSH AX
  00de:05d3  MOV AX,0x7c
  00de:05d6  PUSH DS
  00de:05d7  PUSH AX
  00de:05d8  MOV AL,0xff
  00de:05da  PUSH AX
  00de:05db  CALL 0x00de:01e1
  00de:05de  MOV [0x80],AX
  00de:05e1  CMP AX,-0x1
  00de:05e4  JLE 0x00de:05bb
  00de:05e6  MOV AX,0xffff
  00de:05e9  CMP word ptr [0x68],AX
  00de:05ed  JNZ 0x00de:0622
  00de:05ef  CMP word ptr [0x6a],AX
  00de:05f3  JNZ 0x00de:0622
  00de:05f5  LES BX,[0x78]
  00de:05f9  CMP byte ptr ES:[BX + 0x1],0x0
  00de:05fe  JNZ 0x00de:0605
  00de:0600  MOV AX,0xfdec
  00de:0603  JMP 0x00de:0667
  00de:0605  MOV AX,[0x6c]
  00de:0608  LES BX,[0x74]
  00de:060c  MOV word ptr ES:[BX + 0x4],AX
  00de:0610  MOV AX,[0x6e]
  00de:0613  MOV word ptr ES:[BX + 0x6],AX
  00de:0617  MOV AL,[0xaf]
  00de:061a  MOV AH,0x0
  00de:061c  MOV word ptr ES:[BX + 0xa],AX
  00de:0620  JMP 0x00de:0664
  00de:0622  MOV AX,[0x68]
  00de:0625  MOV [0x6c],AX
  00de:0628  MOV AX,[0x6a]
  00de:062b  MOV [0x6e],AX
  00de:062e  LES BX,[0x70]
  00de:0632  MOV AL,byte ptr ES:[BX]
  00de:0635  MOV AH,0x0
  00de:0637  MOV SI,AX
  00de:0639  LEA AX,[BX + SI + 0x1]
  00de:063c  MOV [0x70],AX
  00de:063f  MOV word ptr [0x72],ES
  00de:0643  DEC byte ptr [0xaf]
  00de:0647  JMP 0x00de:0596
  00de:064a  LES BX,[0x74]
  00de:064e  MOV word ptr ES:[BX + 0xa],0x0
  00de:0654  MOV AX,[0x6c]
  00de:0657  LES BX,[BP + 0x8]
  00de:065a  MOV word ptr ES:[BX],AX
  00de:065d  MOV AX,[0x6e]
  00de:0660  MOV word ptr ES:[BX + 0x2],AX
  00de:0664  MOV AX,0x2
  00de:0667  POP BP
  00de:0668  POP DS
  00de:0669  RETF 0xc

MBACCS_21_JUN_84_066c:
  00de:066c  PUSH DS
  00de:066d  MOV DS,word ptr CS:[0x0]
  00de:0672  PUSH BP
  00de:0673  MOV BP,SP
  00de:0675  MOV AX,word ptr [BP + 0x12]
  00de:0678  OR AX,word ptr [BP + 0x10]
  00de:067b  JZ 0x00de:068a
  00de:067d  LES BX,[BP + 0x10]
  00de:0680  MOV AL,byte ptr ES:[BX]
  00de:0683  MOV [0xb0],AL
  00de:0686  OR AL,AL
  00de:0688  JNZ 0x00de:06a7
  00de:068a  LES BX,[BP + 0x8]
  00de:068d  MOV AX,word ptr ES:[BX]
  00de:0690  LES SI,[BP + 0x14]
  00de:0693  MOV word ptr ES:[SI + 0x30],AX
  00de:0697  PUSH ES
  00de:0698  LES BX,[BP + 0x8]
  00de:069b  MOV AX,word ptr ES:[BX + 0x2]
  00de:069f  POP ES
  00de:06a0  MOV word ptr ES:[SI + 0x32],AX
  00de:06a4  JMP 0x00de:077b
  00de:06a7  MOV AL,[0xb0]
  00de:06aa  DEC AL
  00de:06ac  LES BX,[BP + 0x10]
  00de:06af  MOV byte ptr ES:[BX],AL
  00de:06b2  LES BX,[BP + 0x14]
  00de:06b5  PUSH ES
  00de:06b6  PUSH BX
  00de:06b7  LES BX,[BP + 0x10]
  00de:06ba  PUSH ES
  00de:06bb  PUSH BX
  00de:06bc  MOV AX,0x82
  00de:06bf  PUSH DS
  00de:06c0  PUSH AX
  00de:06c1  CALLF 0x00de:0540
  00de:06c6  MOV [0x9e],AX
  00de:06c9  MOV CL,byte ptr [0xb0]
  00de:06cd  LES BX,[BP + 0x10]
  00de:06d0  MOV byte ptr ES:[BX],CL
  00de:06d3  CMP AX,-0x1
  00de:06d6  JLE 0x00de:0707
  00de:06d8  LES BX,[BP + 0x10]
  00de:06db  PUSH ES
  00de:06dc  PUSH BX
  00de:06dd  MOV AX,0xb0
  00de:06e0  PUSH DS
  00de:06e1  PUSH AX
  00de:06e2  MOV AX,0x8a
  00de:06e5  PUSH DS
  00de:06e6  PUSH AX
  00de:06e7  CALLF 0x00de:0783
  00de:06ec  LES BX,[BP + 0x14]
  00de:06ef  PUSH ES
  00de:06f0  PUSH BX
  00de:06f1  PUSH word ptr [0x82]
  00de:06f5  PUSH word ptr [0x84]
  00de:06f9  MOV AX,0x8e
  00de:06fc  PUSH DS
  00de:06fd  PUSH AX
  00de:06fe  CALL 0x00de:0002
  00de:0701  MOV [0x9e],AX
  00de:0704  CMP AX,-0x1
  00de:0707  JLE 0x00de:077e
  00de:0709  LES BX,[BP + 0x14]
  00de:070c  PUSH ES
  00de:070d  PUSH BX
  00de:070e  LES BX,[0x8e]
  00de:0712  PUSH ES
  00de:0713  PUSH BX
  00de:0714  LES BX,[0x8a]
  00de:0718  PUSH ES
  00de:0719  PUSH BX
  00de:071a  MOV AX,0x86
  00de:071d  PUSH DS
  00de:071e  PUSH AX
  00de:071f  MOV AX,0x96
  00de:0722  PUSH DS
  00de:0723  PUSH AX
  00de:0724  MOV AL,0x0
  00de:0726  PUSH AX
  00de:0727  CALL 0x00de:01e1
  00de:072a  MOV [0x9e],AX
  00de:072d  CMP AX,-0x1
  00de:0730  JLE 0x00de:077e
  00de:0732  LES BX,[BP + 0xc]
  00de:0735  LEA DI,[BX + 0xc]
  00de:0738  MOV SI,0x82
  00de:073b  MOV CX,0x4
  00de:073e  CLD
  00de:073f  MOVSB.REP ES:DI,SI
  00de:0741  LES BX,[BP + 0xc]
  00de:0744  LEA DI,[BX + 0x10]
  00de:0747  MOV SI,0x86
  00de:074a  MOV CX,0x4
  00de:074d  CLD
  00de:074e  MOVSB.REP ES:DI,SI
  00de:0750  MOV AX,[0x98]
  00de:0753  OR AX,word ptr [0x96]
  00de:0757  JNZ 0x00de:0762
  00de:0759  LES BX,[0x8e]
  00de:075d  LEA DI,[BX + 0x14]
  00de:0760  JMP 0x00de:0769
  00de:0762  LES BX,[0x96]
  00de:0766  LEA DI,[BX + 0x10]
  00de:0769  PUSH ES
  00de:076a  LES SI,[BP + 0x8]
  00de:076d  MOV CX,0x4
  00de:0770  PUSH DS
  00de:0771  PUSH ES
  00de:0772  MOV ES,word ptr [BP + -0x2]
  00de:0775  POP DS
  00de:0776  CLD
  00de:0777  MOVSB.REP ES:DI,SI
  00de:0779  POP DS
  00de:077a  POP CX
  00de:077b  MOV AX,0x2
  00de:077e  POP BP
  00de:077f  POP DS
  00de:0780  RETF 0x10

MBACCS_21_JUN_84_0783:
  00de:0783  PUSH DS
  00de:0784  MOV DS,word ptr CS:[0x0]
  00de:0789  PUSH BP
  00de:078a  MOV BP,SP
  00de:078c  MOV AX,word ptr [BP + 0x12]
  00de:078f  OR AX,word ptr [BP + 0x10]
  00de:0792  JNZ 0x00de:079d
  00de:0794  LES BX,[BP + 0xc]
  00de:0797  MOV byte ptr ES:[BX],0x0
  00de:079b  JMP 0x00de:07ad
  00de:079d  LES BX,[BP + 0x10]
  00de:07a0  MOV AL,byte ptr ES:[BX]
  00de:07a3  LES BX,[BP + 0xc]
  00de:07a6  MOV byte ptr ES:[BX],AL
  00de:07a9  OR AL,AL
  00de:07ab  JNZ 0x00de:07ba
  00de:07ad  MOV AX,0x0
  00de:07b0  MOV DX,AX
  00de:07b2  LES BX,[BP + 0x8]
  00de:07b5  MOV word ptr ES:[BX],AX
  00de:07b8  JMP 0x00de:07ff
  00de:07ba  LES BX,[BP + 0x10]
  00de:07bd  LEA AX,[BX + 0x1]
  00de:07c0  MOV [0xa0],AX
  00de:07c3  MOV word ptr [0xa2],ES
  00de:07c7  MOV byte ptr [0xb3],0x1
  00de:07cc  LES BX,[BP + 0xc]
  00de:07cf  MOV AL,byte ptr ES:[BX]
  00de:07d2  CMP AL,byte ptr [0xb3]
  00de:07d6  JBE 0x00de:07f3
  00de:07d8  LES BX,[0xa0]
  00de:07dc  MOV AL,byte ptr ES:[BX]
  00de:07df  MOV AH,0x0
  00de:07e1  MOV SI,AX
  00de:07e3  LEA AX,[BX + SI + 0x1]
  00de:07e6  MOV [0xa0],AX
  00de:07e9  MOV word ptr [0xa2],ES
  00de:07ed  INC byte ptr [0xb3]
  00de:07f1  JMP 0x00de:07cc
  00de:07f3  LES AX,[0xa0]
  00de:07f7  PUSH ES
  00de:07f8  LES BX,[BP + 0x8]
  00de:07fb  MOV word ptr ES:[BX],AX
  00de:07fe  POP DX
  00de:07ff  MOV word ptr ES:[BX + 0x2],DX
  00de:0803  POP BP
  00de:0804  POP DS
  00de:0805  RETF 0xc

MBACCS_21_JUN_84_0808:
  00de:0808  PUSH DS
  00de:0809  MOV DS,word ptr CS:[0x0]
  00de:080e  PUSH BP
  00de:080f  MOV BP,SP
  00de:0811  LES BX,[BP + 0xc]
  00de:0814  MOV byte ptr ES:[BX],0x0
  00de:0818  MOV AX,0x0
  00de:081b  MOV DX,AX
  00de:081d  LES BX,[BP + 0x8]
  00de:0820  MOV word ptr ES:[BX],AX
  00de:0823  MOV word ptr ES:[BX + 0x2],DX
  00de:0827  MOV AX,word ptr [BP + 0x16]
  00de:082a  OR AX,word ptr [BP + 0x14]
  00de:082d  JNZ 0x00de:0832
  00de:082f  JMP 0x00de:08d8
  00de:0832  LES BX,[BP + 0x14]
  00de:0835  PUSH ES
  00de:0836  PUSH BX
  00de:0837  MOV AX,0xb6
  00de:083a  PUSH DS
  00de:083b  PUSH AX
  00de:083c  MOV AX,0xa8
  00de:083f  PUSH DS
  00de:0840  PUSH AX
  00de:0841  CALL 0x00de:0083
  00de:0844  MOV [0xac],AX
  00de:0847  CMP AX,-0x1
  00de:084a  JG 0x00de:084f
  00de:084c  JMP 0x00de:08db
  00de:084f  MOV AL,byte ptr [BP + 0x12]
  00de:0852  OR AL,AL
  00de:0854  JZ 0x00de:08bf
  00de:0856  LES BX,[BP + 0x14]
  00de:0859  CMP byte ptr ES:[BX + 0x4],AL
  00de:085d  JC 0x00de:08bf
  00de:085f  MOV AL,[0xb6]
  00de:0862  MOV AH,0x0
  00de:0864  SHL AX,0x1
  00de:0866  SHL AX,0x1
  00de:0868  LES BX,[0xa8]
  00de:086c  MOV SI,AX
  00de:086e  LEA AX,[BX + SI]
  00de:0870  MOV [0xa4],AX
  00de:0873  MOV word ptr [0xa6],ES
  00de:0877  MOV byte ptr [0xb4],0x0
  00de:087c  MOV AL,byte ptr [BP + 0x12]
  00de:087f  DEC AL
  00de:0881  CMP AL,byte ptr [0xb4]
  00de:0885  JC 0x00de:08bf
  00de:0887  LES BX,[0xa4]
  00de:088b  MOV AL,byte ptr ES:[BX]
  00de:088e  MOV [0xb5],AL
  00de:0891  MOV AH,0x0
  00de:0893  MOV SI,AX
  00de:0895  MOV CL,byte ptr ES:[BX + SI + 0x1]
  00de:0899  MOV byte ptr [0xb6],CL
  00de:089d  LEA BX,[BX + SI + 0x2]
  00de:08a0  MOV word ptr [0xa8],BX
  00de:08a4  MOV word ptr [0xaa],ES
  00de:08a8  MOV CH,0x0
  00de:08aa  SHL CX,0x1
  00de:08ac  SHL CX,0x1
  00de:08ae  MOV SI,CX
  00de:08b0  LEA AX,[BX + SI]
  00de:08b2  MOV [0xa4],AX
  00de:08b5  MOV word ptr [0xa6],ES
  00de:08b9  INC byte ptr [0xb4]
  00de:08bd  JNZ 0x00de:087c
  00de:08bf  MOV AL,[0xb6]
  00de:08c2  LES BX,[BP + 0xc]
  00de:08c5  MOV byte ptr ES:[BX],AL
  00de:08c8  LES AX,[0xa8]
  00de:08cc  PUSH ES
  00de:08cd  LES BX,[BP + 0x8]
  00de:08d0  MOV word ptr ES:[BX],AX
  00de:08d3  POP DX
  00de:08d4  MOV word ptr ES:[BX + 0x2],DX
  00de:08d8  MOV AX,0x2
  00de:08db  POP BP
  00de:08dc  POP DS
  00de:08dd  RETF 0x10
