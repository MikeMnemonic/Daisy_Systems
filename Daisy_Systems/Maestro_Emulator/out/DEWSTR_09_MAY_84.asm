
DEWSTR_09_MAY_84_0002:
  00b5:0002  PUSH DS
  00b5:0003  MOV DS,word ptr CS:[0x0]
  00b5:0008  PUSH BP
  00b5:0009  MOV BP,SP
  00b5:000b  SUB SP,0x24
  00b5:000e  LES BX,[BP + 0x16]
  00b5:0011  LEA BX,[BX + 0x9c]
  00b5:0015  MOV word ptr [BP + -0x8],BX
  00b5:0018  MOV word ptr [BP + -0x6],ES
  00b5:001b  MOV AX,word ptr ES:[BX + 0x8]
  00b5:001f  LES BX,[BP + 0xa]
  00b5:0022  MOV word ptr ES:[BX],AX
  00b5:0025  LES BX,[BP + 0x16]
  00b5:0028  LES AX,ES:[BX + 0x9c]
  00b5:002d  MOV word ptr [BP + -0x4],AX
  00b5:0030  MOV word ptr [BP + -0x2],ES
  00b5:0033  MOV word ptr [BP + -0x1e],0x4
  00b5:0038  MOV word ptr [BP + -0x22],0x1
  00b5:003d  LES BX,[BP + 0xa]
  00b5:0040  MOV AX,word ptr [BP + -0x22]
  00b5:0043  CMP word ptr ES:[BX],AX
  00b5:0046  JBE 0x00b5:009d
  00b5:0048  MOV CX,0x10
  00b5:004b  MUL CX
  00b5:004d  LES BX,[BP + -0x4]
  00b5:0050  MOV SI,AX
  00b5:0052  LES AX,ES:[BX + SI + 0x8]
  00b5:0056  MOV word ptr [BP + -0xc],AX
  00b5:0059  MOV word ptr [BP + -0xa],ES
  00b5:005c  PUSH ES
  00b5:005d  PUSH AX
  00b5:005e  MOV AX,0x0
  00b5:0061  MOV DX,AX
  00b5:0063  PUSH DX
  00b5:0064  PUSH AX
  00b5:0065  MOV AL,0x1
  00b5:0067  PUSH AX
  00b5:0068  MOV AL,0xff
  00b5:006a  PUSH AX
  00b5:006b  CALLF 0x0130:0002
  00b5:0070  MOV word ptr [BP + -0x18],BX
  00b5:0073  MOV word ptr [BP + -0x16],ES
  00b5:0076  LES AX,[BP + -0xc]
  00b5:0079  MOV DI,ES
  00b5:007b  OR DI,AX
  00b5:007d  JZ 0x00b5:0098
  00b5:007f  LES CX,[BP + -0x18]
  00b5:0082  MOV AX,ES
  00b5:0084  OR AX,CX
  00b5:0086  JZ 0x00b5:0098
  00b5:0088  ADD word ptr [BP + -0x1e],0x4
  00b5:008c  LES BX,[BP + -0xc]
  00b5:008f  PUSH ES
  00b5:0090  PUSH BX
  00b5:0091  LES BX,[BP + -0x18]
  00b5:0094  PUSH ES
  00b5:0095  PUSH BX
  00b5:0096  JMP 0x00b5:0065
  00b5:0098  INC word ptr [BP + -0x22]
  00b5:009b  JMP 0x00b5:003d
  00b5:009d  LES BX,[BP + 0x16]
  00b5:00a0  PUSH ES
  00b5:00a1  PUSH BX
  00b5:00a2  PUSH word ptr [BP + -0x1e]
  00b5:00a5  LES BX,[BP + 0xe]
  00b5:00a8  PUSH ES
  00b5:00a9  PUSH BX
  00b5:00aa  LES BX,[BP + 0x12]
  00b5:00ad  PUSH ES
  00b5:00ae  PUSH BX
  00b5:00af  MOV AX,0xffff
  00b5:00b2  PUSH AX
  00b5:00b3  CALLF 0x015e:06cf
  00b5:00b8  MOV word ptr [BP + -0x24],AX
  00b5:00bb  CMP AX,-0x1
  00b5:00be  JG 0x00b5:00c3
  00b5:00c0  JMP 0x00b5:0192
  00b5:00c3  LES BX,[BP + 0x16]
  00b5:00c6  LES AX,ES:[BX + 0x38]
  00b5:00ca  MOV word ptr [BP + -0x18],AX
  00b5:00cd  MOV word ptr [BP + -0x16],ES
  00b5:00d0  LES BX,[BP + 0x12]
  00b5:00d3  LES BX,ES:[BX]
  00b5:00d6  MOV word ptr [BP + -0x10],BX
  00b5:00d9  MOV word ptr [BP + -0xe],ES
  00b5:00dc  MOV byte ptr ES:[BX + 0x5],0xa
  00b5:00e1  LES BX,[BP + 0x12]
  00b5:00e4  LES BX,ES:[BX]
  00b5:00e7  PUSH ES
  00b5:00e8  PUSH BX
  00b5:00e9  LES BX,[BP + -0x10]
  00b5:00ec  PUSH word ptr ES:[BX + 0x1]
  00b5:00f0  CALLF 0x01e2:0002
  00b5:00f5  MOV word ptr [BP + -0x14],BX
  00b5:00f8  MOV word ptr [BP + -0x12],ES
  00b5:00fb  PUSH ES
  00b5:00fc  LES AX,[BP + -0x18]
  00b5:00ff  PUSH ES
  00b5:0100  MOV ES,word ptr [BP + -0x26]
  00b5:0103  MOV word ptr ES:[BX],AX
  00b5:0106  POP DX
  00b5:0107  MOV word ptr ES:[BX + 0x2],DX
  00b5:010b  MOV AX,0x1
  00b5:010e  MOV word ptr [BP + -0x20],AX
  00b5:0111  MOV word ptr [BP + -0x22],AX
  00b5:0114  POP CX
  00b5:0115  LES BX,[BP + 0xa]
  00b5:0118  MOV AX,word ptr [BP + -0x22]
  00b5:011b  CMP word ptr ES:[BX],AX
  00b5:011e  JBE 0x00b5:0186
  00b5:0120  MOV CX,0x10
  00b5:0123  MUL CX
  00b5:0125  LES BX,[BP + -0x4]
  00b5:0128  MOV SI,AX
  00b5:012a  LES AX,ES:[BX + SI + 0x8]
  00b5:012e  MOV word ptr [BP + -0xc],AX
  00b5:0131  MOV word ptr [BP + -0xa],ES
  00b5:0134  PUSH ES
  00b5:0135  PUSH AX
  00b5:0136  MOV AX,0x0
  00b5:0139  MOV DX,AX
  00b5:013b  PUSH DX
  00b5:013c  PUSH AX
  00b5:013d  MOV AL,0x1
  00b5:013f  PUSH AX
  00b5:0140  MOV AL,0xff
  00b5:0142  PUSH AX
  00b5:0143  CALLF 0x0130:0002
  00b5:0148  MOV word ptr [BP + -0x18],BX
  00b5:014b  MOV word ptr [BP + -0x16],ES
  00b5:014e  MOV AX,word ptr [BP + -0xa]
  00b5:0151  OR AX,word ptr [BP + -0xc]
  00b5:0154  JZ 0x00b5:0181
  00b5:0156  LES AX,[BP + -0x18]
  00b5:0159  MOV DI,ES
  00b5:015b  OR DI,AX
  00b5:015d  JZ 0x00b5:0181
  00b5:015f  MOV SI,word ptr [BP + -0x20]
  00b5:0162  SHL SI,0x1
  00b5:0164  SHL SI,0x1
  00b5:0166  PUSH ES
  00b5:0167  LES BX,[BP + -0x14]
  00b5:016a  MOV word ptr ES:[BX + SI],AX
  00b5:016d  POP DX
  00b5:016e  MOV word ptr ES:[BX + SI + 0x2],DX
  00b5:0172  INC word ptr [BP + -0x20]
  00b5:0175  LES BX,[BP + -0xc]
  00b5:0178  PUSH ES
  00b5:0179  PUSH BX
  00b5:017a  LES BX,[BP + -0x18]
  00b5:017d  PUSH ES
  00b5:017e  PUSH BX
  00b5:017f  JMP 0x00b5:013d
  00b5:0181  INC word ptr [BP + -0x22]
  00b5:0184  JMP 0x00b5:0115
  00b5:0186  MOV AX,word ptr [BP + -0x20]
  00b5:0189  LES BX,[BP + 0xa]
  00b5:018c  MOV word ptr ES:[BX],AX
  00b5:018f  MOV AX,0x2
  00b5:0192  MOV SP,BP
  00b5:0194  POP BP
  00b5:0195  POP DS
  00b5:0196  RETF 0x12

DEWSTR_09_MAY_84_0199:
  00b5:0199  PUSH DS
  00b5:019a  MOV DS,word ptr CS:[0x0]
  00b5:019f  PUSH BP
  00b5:01a0  MOV BP,SP
  00b5:01a2  SUB SP,0x12
  00b5:01a5  LES BX,[BP + 0x8]
  00b5:01a8  LEA AX,[BX + 0x9c]
  00b5:01ac  MOV word ptr [BP + -0x4],AX
  00b5:01af  MOV word ptr [BP + -0x2],ES
  00b5:01b2  LES BX,[BP + 0x8]
  00b5:01b5  LES AX,ES:[BX + 0x9c]
  00b5:01ba  MOV word ptr [BP + -0x8],AX
  00b5:01bd  MOV word ptr [BP + -0x6],ES
  00b5:01c0  MOV word ptr [BP + -0x10],0x2
  00b5:01c5  MOV word ptr [BP + -0x12],0x1
  00b5:01ca  LES BX,[BP + -0x4]
  00b5:01cd  MOV AX,word ptr ES:[BX + 0x8]
  00b5:01d1  DEC AX
  00b5:01d2  MOV CX,word ptr [BP + -0x12]
  00b5:01d5  CMP AX,CX
  00b5:01d7  JC 0x00b5:021b
  00b5:01d9  MOV AX,CX
  00b5:01db  MOV CX,0x10
  00b5:01de  MUL CX
  00b5:01e0  LES BX,[BP + -0x8]
  00b5:01e3  MOV SI,AX
  00b5:01e5  LES DX,ES:[BX + SI + 0x8]
  00b5:01e9  MOV DI,ES
  00b5:01eb  OR DI,DX
  00b5:01ed  JZ 0x00b5:0216
  00b5:01ef  LES BX,[BP + 0x8]
  00b5:01f2  PUSH ES
  00b5:01f3  PUSH BX
  00b5:01f4  LES BX,[BP + -0x8]
  00b5:01f7  LES BX,ES:[BX + SI + 0xc]
  00b5:01fb  PUSH ES
  00b5:01fc  PUSH BX
  00b5:01fd  LES BX,[BP + -0x8]
  00b5:0200  LES BX,ES:[BX + SI + 0x8]
  00b5:0204  PUSH ES
  00b5:0205  PUSH BX
  00b5:0206  CALLF 0x0160:00cb
  00b5:020b  MOV word ptr [BP + -0xe],AX
  00b5:020e  CMP AX,-0x1
  00b5:0211  JG 0x00b5:0216
  00b5:0213  MOV word ptr [BP + -0x10],AX
  00b5:0216  INC word ptr [BP + -0x12]
  00b5:0219  JNZ 0x00b5:01ca
  00b5:021b  LES BX,[BP + -0x4]
  00b5:021e  MOV word ptr ES:[BX + 0x8],0x1
  00b5:0224  MOV AX,word ptr [BP + -0x10]
  00b5:0227  MOV SP,BP
  00b5:0229  POP BP
  00b5:022a  POP DS
  00b5:022b  RETF 0x4

DEWSTR_09_MAY_84_02eb:
  00b5:02eb  PUSH DS
  00b5:02ec  MOV DS,word ptr CS:[0x0]
  00b5:02f1  PUSH BP
  00b5:02f2  MOV BP,SP
  00b5:02f4  SUB SP,0xc
  00b5:02f7  LES BX,[BP + 0xa]
  00b5:02fa  LEA AX,[BX + 0x9c]
  00b5:02fe  MOV word ptr [BP + -0x4],AX
  00b5:0301  MOV word ptr [BP + -0x2],ES
  00b5:0304  LES BX,[BP + 0xa]
  00b5:0307  LES AX,ES:[BX + 0x9c]
  00b5:030c  MOV word ptr [BP + -0x8],AX
  00b5:030f  MOV word ptr [BP + -0x6],ES
  00b5:0312  MOV word ptr [BP + -0xc],0x1
  00b5:0317  LES BX,[BP + -0x4]
  00b5:031a  MOV AX,word ptr ES:[BX + 0x8]
  00b5:031e  DEC AX
  00b5:031f  MOV CX,word ptr [BP + -0xc]
  00b5:0322  CMP AX,CX
  00b5:0324  JC 0x00b5:0355
  00b5:0326  MOV AX,CX
  00b5:0328  MOV CX,0x10
  00b5:032b  MUL CX
  00b5:032d  LES BX,[BP + -0x8]
  00b5:0330  MOV SI,AX
  00b5:0332  LES DX,ES:[BX + SI]
  00b5:0335  MOV DI,ES
  00b5:0337  OR DI,DX
  00b5:0339  JZ 0x00b5:0350
  00b5:033b  LES BX,[BP + 0xa]
  00b5:033e  PUSH ES
  00b5:033f  PUSH BX
  00b5:0340  LES BX,[BP + -0x8]
  00b5:0343  LES BX,ES:[BX + SI]
  00b5:0346  PUSH ES
  00b5:0347  PUSH BX
  00b5:0348  PUSH word ptr [BP + 0x8]
  00b5:034b  CALLF 0x0112:0002
  00b5:0350  INC word ptr [BP + -0xc]
  00b5:0353  JNZ 0x00b5:0317
  00b5:0355  MOV AX,0x2
  00b5:0358  MOV SP,BP
  00b5:035a  POP BP
  00b5:035b  POP DS
  00b5:035c  RETF 0x6

FUN_00b5_03d5:
  00b5:03d5  PUSH BP
  00b5:03d6  MOV BP,SP
  00b5:03d8  SUB SP,0x6
  00b5:03db  LES BX,[BP + 0xa]
  00b5:03de  LES BX,ES:[BX + 0x2]
  00b5:03e2  MOV word ptr [BP + -0x4],BX
  00b5:03e5  MOV word ptr [BP + -0x2],ES
  00b5:03e8  PUSH ES
  00b5:03e9  LES SI,[BP + 0x6]
  00b5:03ec  MOV AL,byte ptr ES:[SI + 0x1f]
  00b5:03f0  POP ES
  00b5:03f1  MOV byte ptr ES:[BX + 0x3],AL
  00b5:03f5  LES BX,[BP + 0x6]
  00b5:03f8  LES AX,ES:[BX]
  00b5:03fb  MOV DI,ES
  00b5:03fd  OR DI,AX
  00b5:03ff  JZ 0x00b5:041b
  00b5:0401  PUSH ES
  00b5:0402  PUSH AX
  00b5:0403  CALLF 0x01b4:0002
  00b5:0408  MOV word ptr [BP + -0x6],AX
  00b5:040b  CMP AX,-0x1
  00b5:040e  JG 0x00b5:041b
  00b5:0410  LES BX,[BP + 0xa]
  00b5:0413  PUSH ES
  00b5:0414  PUSH BX
  00b5:0415  PUSH AX
  00b5:0416  CALLF 0x0182:0002
  00b5:041b  LES BX,[BP + 0x6]
  00b5:041e  LES AX,ES:[BX + 0x4]
  00b5:0422  MOV DI,ES
  00b5:0424  OR DI,AX
  00b5:0426  JZ 0x00b5:0442
  00b5:0428  PUSH ES
  00b5:0429  PUSH AX
  00b5:042a  CALLF 0x01b4:0002
  00b5:042f  MOV word ptr [BP + -0x6],AX
  00b5:0432  CMP AX,-0x1
  00b5:0435  JG 0x00b5:0442
  00b5:0437  LES BX,[BP + 0xa]
  00b5:043a  PUSH ES
  00b5:043b  PUSH BX
  00b5:043c  PUSH AX
  00b5:043d  CALLF 0x0182:0002
  00b5:0442  LES BX,[BP + 0x6]
  00b5:0445  LES AX,ES:[BX + 0x10]
  00b5:0449  MOV DI,ES
  00b5:044b  OR DI,AX
  00b5:044d  JZ 0x00b5:047e
  00b5:044f  LES BX,[BP + 0xa]
  00b5:0452  PUSH ES
  00b5:0453  PUSH BX
  00b5:0454  LES BX,[BP + 0x6]
  00b5:0457  LES BX,ES:[BX + 0x14]
  00b5:045b  PUSH ES
  00b5:045c  PUSH BX
  00b5:045d  LES BX,[BP + 0x6]
  00b5:0460  LES BX,ES:[BX + 0x10]
  00b5:0464  PUSH ES
  00b5:0465  PUSH BX
  00b5:0466  CALLF 0x0160:00cb
  00b5:046b  MOV word ptr [BP + -0x6],AX
  00b5:046e  CMP AX,-0x1
  00b5:0471  JG 0x00b5:047e
  00b5:0473  LES BX,[BP + 0xa]
  00b5:0476  PUSH ES
  00b5:0477  PUSH BX
  00b5:0478  PUSH AX
  00b5:0479  CALLF 0x0182:0002
  00b5:047e  MOV AX,word ptr [BP + 0x4]
  00b5:0481  MOV SP,BP
  00b5:0483  POP BP
  00b5:0484  RET 0xa

FUN_00b5_0487:
  00b5:0487  PUSH BP
  00b5:0488  MOV BP,SP
  00b5:048a  SUB SP,0x20
  00b5:048d  LES BX,[BP + 0x4]
  00b5:0490  LES AX,ES:[BX + 0x8]
  00b5:0494  MOV word ptr [BP + -0x18],AX
  00b5:0497  MOV word ptr [BP + -0x16],ES
  00b5:049a  MOV AX,0x0
  00b5:049d  MOV DX,AX
  00b5:049f  MOV word ptr [BP + -0x4],AX
  00b5:04a2  MOV word ptr [BP + -0x2],DX
  00b5:04a5  LES BX,[BP + -0x4]
  00b5:04a8  PUSH ES
  00b5:04a9  PUSH BX
  00b5:04aa  LEA AX,[BP + -0x1a]
  00b5:04ad  PUSH SS
  00b5:04ae  PUSH AX
  00b5:04af  LES BX,[BP + 0x8]
  00b5:04b2  PUSH ES
  00b5:04b3  PUSH BX
  00b5:04b4  LES BX,[BP + 0x4]
  00b5:04b7  PUSH word ptr ES:[BX + 0x1e]
  00b5:04bb  CALLF 0x0136:0002
  00b5:04c0  MOV word ptr [BP + -0x4],BX
  00b5:04c3  MOV word ptr [BP + -0x2],ES
  00b5:04c6  MOV AX,ES
  00b5:04c8  OR AX,BX
  00b5:04ca  JNZ 0x00b5:04cf
  00b5:04cc  JMP 0x00b5:062b
  00b5:04cf  PUSH word ptr [BP + -0x1a]
  00b5:04d2  LES BX,[BP + 0x8]
  00b5:04d5  PUSH ES
  00b5:04d6  PUSH BX
  00b5:04d7  CALLF 0x0132:0002
  00b5:04dc  MOV word ptr [BP + -0x8],BX
  00b5:04df  MOV word ptr [BP + -0x6],ES
  00b5:04e2  MOV AX,0x0
  00b5:04e5  MOV word ptr [BP + -0x1e],AX
  00b5:04e8  LES BX,[BP + -0x4]
  00b5:04eb  MOV CX,word ptr ES:[BX + 0x3]
  00b5:04ef  LES SI,[BP + -0x18]
  00b5:04f2  CMP CX,word ptr ES:[SI + 0x3]
  00b5:04f6  MOV CL,0xff
  00b5:04f8  JNZ 0x00b5:04fb
  00b5:04fa  INC CX
  00b5:04fb  PUSH CX
  00b5:04fc  LES BX,[BP + 0x8]
  00b5:04ff  PUSH ES
  00b5:0500  PUSH BX
  00b5:0501  LEA DX,[BP + -0x1e]
  00b5:0504  PUSH SS
  00b5:0505  PUSH DX
  00b5:0506  LES BX,[BP + -0x4]
  00b5:0509  PUSH ES
  00b5:050a  PUSH BX
  00b5:050b  MOV BL,0xff
  00b5:050d  PUSH BX
  00b5:050e  PUSH AX
  00b5:050f  CALLF 0x01a4:0002
  00b5:0514  MOV AX,ES
  00b5:0516  OR AX,BX
  00b5:0518  MOV AL,0xff
  00b5:051a  JZ 0x00b5:051d
  00b5:051c  INC AX
  00b5:051d  POP CX
  00b5:051e  AND CL,AL
  00b5:0520  PUSH CX
  00b5:0521  LES BX,[BP + -0x18]
  00b5:0524  PUSH word ptr ES:[BX + 0x8]
  00b5:0528  PUSH word ptr ES:[BX + 0xa]
  00b5:052c  PUSH word ptr ES:[BX + 0xe]
  00b5:0530  PUSH word ptr ES:[BX + 0xc]
  00b5:0534  LES BX,[BP + -0x4]
  00b5:0537  PUSH word ptr ES:[BX + 0x8]
  00b5:053b  PUSH word ptr ES:[BX + 0xa]
  00b5:053f  PUSH word ptr ES:[BX + 0xe]
  00b5:0543  PUSH word ptr ES:[BX + 0xc]
  00b5:0547  CALLF 0x0148:0002
  00b5:054c  POP CX
  00b5:054d  AND AL,CL
  00b5:054f  RCR AL,0x1
  00b5:0551  JC 0x00b5:0556
  00b5:0553  JMP 0x00b5:04a5
  00b5:0556  LES BX,[BP + -0x4]
  00b5:0559  PUSH ES
  00b5:055a  PUSH BX
  00b5:055b  MOV AX,0x0
  00b5:055e  MOV DX,AX
  00b5:0560  PUSH DX
  00b5:0561  PUSH AX
  00b5:0562  MOV AL,0x6
  00b5:0564  PUSH AX
  00b5:0565  MOV AL,0xff
  00b5:0567  PUSH AX
  00b5:0568  CALLF 0x0130:0002
  00b5:056d  MOV word ptr [BP + -0xc],BX
  00b5:0570  MOV word ptr [BP + -0xa],ES
  00b5:0573  PUSH ES
  00b5:0574  PUSH BX
  00b5:0575  MOV AX,0x12
  00b5:0578  PUSH AX
  00b5:0579  CALLF 0x01e2:0002
  00b5:057e  MOV word ptr [BP + -0x10],BX
  00b5:0581  MOV word ptr [BP + -0xe],ES
  00b5:0584  MOV AX,0x0
  00b5:0587  MOV word ptr [BP + -0x1c],AX
  00b5:058a  MOV word ptr [BP + -0x1e],AX
  00b5:058d  LES BX,[BP + -0xc]
  00b5:0590  MOV AX,word ptr ES:[BX + 0x10]
  00b5:0594  DEC AX
  00b5:0595  MOV CX,word ptr [BP + -0x1e]
  00b5:0598  CMP AX,CX
  00b5:059a  JC 0x00b5:05c2
  00b5:059c  MOV AX,CX
  00b5:059e  MOV CX,0xe
  00b5:05a1  MUL CX
  00b5:05a3  LES BX,[BP + -0x18]
  00b5:05a6  MOV DX,word ptr ES:[BX + 0x3]
  00b5:05aa  MOV SI,AX
  00b5:05ac  LES BX,[BP + -0x10]
  00b5:05af  CMP word ptr ES:[BX + SI],DX
  00b5:05b2  JZ 0x00b5:05ba
  00b5:05b4  CMP word ptr ES:[BX + SI + 0x7],DX
  00b5:05b8  JNZ 0x00b5:05bd
  00b5:05ba  INC word ptr [BP + -0x1c]
  00b5:05bd  INC word ptr [BP + -0x1e]
  00b5:05c0  JNZ 0x00b5:058d
  00b5:05c2  CMP word ptr [BP + -0x1c],0x0
  00b5:05c6  JZ 0x00b5:0628
  00b5:05c8  LES BX,[BP + 0x4]
  00b5:05cb  LES BX,ES:[BX + 0x4]
  00b5:05cf  PUSH ES
  00b5:05d0  PUSH BX
  00b5:05d1  LEA AX,[BP + -0x14]
  00b5:05d4  PUSH SS
  00b5:05d5  PUSH AX
  00b5:05d6  CALLF 0x01c6:0002
  00b5:05db  MOV word ptr [BP + -0x20],AX
  00b5:05de  CMP AX,-0x1
  00b5:05e1  JLE 0x00b5:062e
  00b5:05e3  LES AX,[BP + -0x4]
  00b5:05e6  PUSH ES
  00b5:05e7  LES BX,[BP + -0x14]
  00b5:05ea  MOV word ptr ES:[BX],AX
  00b5:05ed  POP DX
  00b5:05ee  MOV word ptr ES:[BX + 0x2],DX
  00b5:05f2  LES AX,[BP + -0x8]
  00b5:05f5  PUSH ES
  00b5:05f6  LES BX,[BP + -0x14]
  00b5:05f9  MOV word ptr ES:[BX + 0x4],AX
  00b5:05fd  POP DX
  00b5:05fe  MOV word ptr ES:[BX + 0x6],DX
  00b5:0602  LES BX,[BP + -0x4]
  00b5:0605  MOV AX,word ptr ES:[BX + 0x3]
  00b5:0609  LES BX,[BP + -0x14]
  00b5:060c  MOV word ptr ES:[BX + 0x8],AX
  00b5:0610  MOV AX,word ptr [BP + -0x1c]
  00b5:0613  LES BX,[BP + -0x14]
  00b5:0616  MOV word ptr ES:[BX + 0xa],AX
  00b5:061a  LES BX,[BP + -0x4]
  00b5:061d  MOV AL,byte ptr ES:[BX + 0x5]
  00b5:0621  LES BX,[BP + -0x14]
  00b5:0624  MOV byte ptr ES:[BX + 0xc],AL
  00b5:0628  JMP 0x00b5:04a5
  00b5:062b  MOV AX,0x2
  00b5:062e  MOV SP,BP
  00b5:0630  POP BP
  00b5:0631  RET 0x8

FUN_00b5_0634:
  00b5:0634  PUSH BP
  00b5:0635  MOV BP,SP
  00b5:0637  SUB SP,0x32
  00b5:063a  LES BX,[BP + 0x8]
  00b5:063d  LES AX,ES:[BX + 0x2]
  00b5:0641  MOV word ptr [BP + -0x4],AX
  00b5:0644  MOV word ptr [BP + -0x2],ES
  00b5:0647  LES BX,[BP + 0x4]
  00b5:064a  LES AX,ES:[BX + 0x8]
  00b5:064e  MOV word ptr [BP + -0x1c],AX
  00b5:0651  MOV word ptr [BP + -0x1a],ES
  00b5:0654  LES BX,[BP + 0x4]
  00b5:0657  LES BX,ES:[BX]
  00b5:065a  PUSH ES
  00b5:065b  PUSH BX
  00b5:065c  CALLF 0x01be:0002
  00b5:0661  LES BX,[BP + 0x4]
  00b5:0664  LES BX,ES:[BX + 0x4]
  00b5:0668  PUSH ES
  00b5:0669  PUSH BX
  00b5:066a  CALLF 0x01be:0002
  00b5:066f  LES BX,[BP + 0x4]
  00b5:0672  LES BX,ES:[BX + 0x4]
  00b5:0676  PUSH ES
  00b5:0677  PUSH BX
  00b5:0678  LEA AX,[BP + -0x14]
  00b5:067b  PUSH SS
  00b5:067c  PUSH AX
  00b5:067d  CALLF 0x01bc:0002
  00b5:0682  CMP AX,0x2
  00b5:0685  JZ 0x00b5:068a
  00b5:0687  JMP 0x00b5:091e
  00b5:068a  MOV word ptr [BP + -0x2a],0x0
  00b5:068f  MOV byte ptr [BP + -0x2f],0xff
  00b5:0693  LES BX,[BP + -0x14]
  00b5:0696  MOV AX,word ptr ES:[BX + 0xa]
  00b5:069a  CMP AX,word ptr [BP + -0x2a]
  00b5:069d  JBE 0x00b5:066f
  00b5:069f  MOV AL,byte ptr [BP + -0x2f]
  00b5:06a2  RCR AL,0x1
  00b5:06a4  JNC 0x00b5:066f
  00b5:06a6  LES BX,ES:[BX]
  00b5:06a9  PUSH ES
  00b5:06aa  PUSH BX
  00b5:06ab  MOV AX,0x0
  00b5:06ae  MOV DX,AX
  00b5:06b0  PUSH DX
  00b5:06b1  PUSH AX
  00b5:06b2  MOV AL,0x6
  00b5:06b4  PUSH AX
  00b5:06b5  MOV AL,0xff
  00b5:06b7  PUSH AX
  00b5:06b8  CALLF 0x0130:0002
  00b5:06bd  MOV word ptr [BP + -0x8],BX
  00b5:06c0  MOV word ptr [BP + -0x6],ES
  00b5:06c3  PUSH ES
  00b5:06c4  PUSH BX
  00b5:06c5  MOV AX,0x12
  00b5:06c8  PUSH AX
  00b5:06c9  CALLF 0x01e2:0002
  00b5:06ce  MOV word ptr [BP + -0xc],BX
  00b5:06d1  MOV word ptr [BP + -0xa],ES
  00b5:06d4  MOV AX,0x0
  00b5:06d7  MOV DX,AX
  00b5:06d9  MOV word ptr [BP + -0x10],AX
  00b5:06dc  MOV word ptr [BP + -0xe],DX
  00b5:06df  MOV AL,0x0
  00b5:06e1  MOV byte ptr [BP + -0x31],AL
  00b5:06e4  MOV byte ptr [BP + -0x30],AL
  00b5:06e7  MOV AH,0x0
  00b5:06e9  MOV word ptr [BP + -0x2c],AX
  00b5:06ec  LES BX,[BP + -0x8]
  00b5:06ef  MOV AX,word ptr ES:[BX + 0x10]
  00b5:06f3  CMP AX,word ptr [BP + -0x2c]
  00b5:06f6  JBE 0x00b5:075d
  00b5:06f8  MOV AL,byte ptr [BP + -0x30]
  00b5:06fb  RCR AL,0x1
  00b5:06fd  JC 0x00b5:075d
  00b5:06ff  MOV AL,byte ptr [BP + -0x31]
  00b5:0702  RCR AL,0x1
  00b5:0704  JC 0x00b5:075d
  00b5:0706  LES BX,[BP + -0x14]
  00b5:0709  LES BX,ES:[BX]
  00b5:070c  PUSH ES
  00b5:070d  PUSH BX
  00b5:070e  LES BX,[BP + -0x10]
  00b5:0711  PUSH ES
  00b5:0712  PUSH BX
  00b5:0713  MOV AL,0x1
  00b5:0715  PUSH AX
  00b5:0716  MOV AL,0xff
  00b5:0718  PUSH AX
  00b5:0719  CALLF 0x0130:0002
  00b5:071e  MOV word ptr [BP + -0x10],BX
  00b5:0721  MOV word ptr [BP + -0xe],ES
  00b5:0724  MOV AX,word ptr [BP + -0x2c]
  00b5:0727  MOV CX,0xe
  00b5:072a  MUL CX
  00b5:072c  LES BX,[BP + -0xc]
  00b5:072f  MOV SI,AX
  00b5:0731  MOV CX,word ptr ES:[BX + SI]
  00b5:0734  LES DI,[BP + -0x1c]
  00b5:0737  CMP CX,word ptr ES:[DI + 0x3]
  00b5:073b  MOV CL,0xff
  00b5:073d  JZ 0x00b5:0740
  00b5:073f  INC CX
  00b5:0740  MOV byte ptr [BP + -0x30],CL
  00b5:0743  PUSH ES
  00b5:0744  LES BX,[BP + -0xc]
  00b5:0747  MOV AX,word ptr ES:[BX + SI + 0x7]
  00b5:074b  POP ES
  00b5:074c  CMP AX,word ptr ES:[DI + 0x3]
  00b5:0750  MOV AL,0xff
  00b5:0752  JZ 0x00b5:0755
  00b5:0754  INC AX
  00b5:0755  MOV byte ptr [BP + -0x31],AL
  00b5:0758  INC word ptr [BP + -0x2c]
  00b5:075b  JMP 0x00b5:06ec
  00b5:075d  DEC word ptr [BP + -0x2c]
  00b5:0760  MOV AL,byte ptr [BP + -0x30]
  00b5:0763  RCR AL,0x1
  00b5:0765  JC 0x00b5:0771
  00b5:0767  MOV AL,byte ptr [BP + -0x31]
  00b5:076a  RCR AL,0x1
  00b5:076c  JC 0x00b5:0771
  00b5:076e  JMP 0x00b5:090f
  00b5:0771  LES BX,[BP + 0x4]
  00b5:0774  LES BX,ES:[BX]
  00b5:0777  PUSH ES
  00b5:0778  PUSH BX
  00b5:0779  LEA AX,[BP + -0x18]
  00b5:077c  PUSH SS
  00b5:077d  PUSH AX
  00b5:077e  CALLF 0x01c6:0002
  00b5:0783  MOV word ptr [BP + -0x2e],AX
  00b5:0786  CMP AX,-0x1
  00b5:0789  JG 0x00b5:078e
  00b5:078b  JMP 0x00b5:0921
  00b5:078e  LES BX,[BP + -0x14]
  00b5:0791  LES AX,ES:[BX]
  00b5:0794  PUSH ES
  00b5:0795  LES BX,[BP + -0x18]
  00b5:0798  MOV word ptr ES:[BX],AX
  00b5:079b  POP DX
  00b5:079c  MOV word ptr ES:[BX + 0x2],DX
  00b5:07a0  LES BX,[BP + -0x14]
  00b5:07a3  LES AX,ES:[BX + 0x4]
  00b5:07a7  PUSH ES
  00b5:07a8  LES BX,[BP + -0x18]
  00b5:07ab  MOV word ptr ES:[BX + 0x4],AX
  00b5:07af  POP DX
  00b5:07b0  MOV word ptr ES:[BX + 0x6],DX
  00b5:07b4  LES AX,[BP + -0x10]
  00b5:07b7  PUSH ES
  00b5:07b8  LES BX,[BP + -0x18]
  00b5:07bb  MOV word ptr ES:[BX + 0x8],AX
  00b5:07bf  POP DX
  00b5:07c0  MOV word ptr ES:[BX + 0xa],DX
  00b5:07c4  MOV AX,word ptr [BP + -0x2c]
  00b5:07c7  MOV CX,0xe
  00b5:07ca  MUL CX
  00b5:07cc  LES BX,[BP + -0xc]
  00b5:07cf  MOV SI,AX
  00b5:07d1  MOV AX,word ptr ES:[BX + SI + 0x7]
  00b5:07d5  LES BX,[BP + -0x18]
  00b5:07d8  MOV word ptr ES:[BX + 0x14],AX
  00b5:07dc  LES BX,[BP + -0x10]
  00b5:07df  MOV AX,word ptr ES:[BX + 0xa]
  00b5:07e3  LES BX,[BP + -0x18]
  00b5:07e6  MOV word ptr ES:[BX + 0xc],AX
  00b5:07ea  LES BX,[BP + -0x10]
  00b5:07ed  MOV AX,word ptr ES:[BX + 0xc]
  00b5:07f1  LES BX,[BP + -0x18]
  00b5:07f4  MOV word ptr ES:[BX + 0xe],AX
  00b5:07f8  LES BX,[BP + -0x10]
  00b5:07fb  PUSH ES
  00b5:07fc  PUSH BX
  00b5:07fd  LES BX,[BP + -0x18]
  00b5:0800  LEA AX,[BX + 0x10]
  00b5:0803  PUSH ES
  00b5:0804  PUSH AX
  00b5:0805  CALLF 0x01dc:0002
  00b5:080a  MOV AL,byte ptr [BP + -0x30]
  00b5:080d  XOR AL,byte ptr [BP + -0x31]
  00b5:0810  NOT AL
  00b5:0812  LES BX,[BP + -0x18]
  00b5:0815  MOV byte ptr ES:[BX + 0x16],AL
  00b5:0819  LES BX,[BP + -0x18]
  00b5:081c  MOV byte ptr ES:[BX + 0x17],0x0
  00b5:0821  LES BX,[BP + -0x18]
  00b5:0824  MOV AL,byte ptr ES:[BX + 0x16]
  00b5:0828  RCR AL,0x1
  00b5:082a  JNC 0x00b5:082f
  00b5:082c  JMP 0x00b5:090f
  00b5:082f  MOV AL,byte ptr [BP + -0x31]
  00b5:0832  RCR AL,0x1
  00b5:0834  JNC 0x00b5:0884
  00b5:0836  MOV AX,word ptr ES:[BX + 0x10]
  00b5:083a  MOV word ptr ES:[BX + 0xc],AX
  00b5:083e  LES BX,[BP + -0x18]
  00b5:0841  MOV AX,word ptr ES:[BX + 0x12]
  00b5:0845  MOV word ptr ES:[BX + 0xe],AX
  00b5:0849  LES BX,[BP + -0x10]
  00b5:084c  MOV AX,word ptr ES:[BX + 0xa]
  00b5:0850  LES BX,[BP + -0x18]
  00b5:0853  MOV word ptr ES:[BX + 0x10],AX
  00b5:0857  LES BX,[BP + -0x10]
  00b5:085a  MOV AX,word ptr ES:[BX + 0xc]
  00b5:085e  LES BX,[BP + -0x18]
  00b5:0861  MOV word ptr ES:[BX + 0x12],AX
  00b5:0865  MOV AX,word ptr [BP + -0x2c]
  00b5:0868  MOV CX,0xe
  00b5:086b  MUL CX
  00b5:086d  LES BX,[BP + -0xc]
  00b5:0870  MOV SI,AX
  00b5:0872  MOV AX,word ptr ES:[BX + SI]
  00b5:0875  LES BX,[BP + -0x18]
  00b5:0878  MOV word ptr ES:[BX + 0x14],AX
  00b5:087c  LES BX,[BP + -0x18]
  00b5:087f  MOV byte ptr ES:[BX + 0x17],0xff
  00b5:0884  LES BX,[BP + -0x14]
  00b5:0887  CMP byte ptr ES:[BX + 0xc],0x3
  00b5:088c  JNZ 0x00b5:0898
  00b5:088e  LES BX,[BP + -0x4]
  00b5:0891  MOV byte ptr ES:[BX + 0x3],0x0
  00b5:0896  JMP 0x00b5:08a0
  00b5:0898  LES BX,[BP + -0x4]
  00b5:089b  MOV byte ptr ES:[BX + 0x3],0x1
  00b5:08a0  MOV AX,0x0
  00b5:08a3  MOV DX,AX
  00b5:08a5  MOV word ptr [BP + -0x28],AX
  00b5:08a8  MOV word ptr [BP + -0x26],DX
  00b5:08ab  LES BX,[BP + 0x8]
  00b5:08ae  PUSH ES
  00b5:08af  PUSH BX
  00b5:08b0  LES BX,[BP + -0x14]
  00b5:08b3  LES BX,ES:[BX]
  00b5:08b6  PUSH ES
  00b5:08b7  PUSH BX
  00b5:08b8  LES BX,[BP + -0x14]
  00b5:08bb  LES BX,ES:[BX + 0x4]
  00b5:08bf  PUSH ES
  00b5:08c0  PUSH BX
  00b5:08c1  LES BX,[BP + -0x10]
  00b5:08c4  PUSH ES
  00b5:08c5  PUSH BX
  00b5:08c6  LEA AX,[BP + -0x20]
  00b5:08c9  PUSH SS
  00b5:08ca  PUSH AX
  00b5:08cb  LEA AX,[BP + -0x24]
  00b5:08ce  PUSH SS
  00b5:08cf  PUSH AX
  00b5:08d0  LES BX,[BP + 0x4]
  00b5:08d3  LEA AX,[BX + 0x1c]
  00b5:08d6  PUSH ES
  00b5:08d7  PUSH AX
  00b5:08d8  LEA AX,[BP + -0x28]
  00b5:08db  PUSH SS
  00b5:08dc  PUSH AX
  00b5:08dd  PUSH SS
  00b5:08de  PUSH AX
  00b5:08df  PUSH SS
  00b5:08e0  PUSH AX
  00b5:08e1  PUSH SS
  00b5:08e2  PUSH AX
  00b5:08e3  CALLF 0x0025:2203
  00b5:08e8  MOV word ptr [BP + -0x2e],AX
  00b5:08eb  CMP AX,-0x1
  00b5:08ee  JLE 0x00b5:0921
  00b5:08f0  LES AX,[BP + -0x20]
  00b5:08f3  PUSH ES
  00b5:08f4  LES BX,[BP + -0x14]
  00b5:08f7  MOV word ptr ES:[BX],AX
  00b5:08fa  POP DX
  00b5:08fb  MOV word ptr ES:[BX + 0x2],DX
  00b5:08ff  LES AX,[BP + -0x24]
  00b5:0902  PUSH ES
  00b5:0903  LES BX,[BP + -0x14]
  00b5:0906  MOV word ptr ES:[BX + 0x4],AX
  00b5:090a  POP DX
  00b5:090b  MOV word ptr ES:[BX + 0x6],DX
  00b5:090f  MOV AL,byte ptr [BP + -0x30]
  00b5:0912  XOR AL,byte ptr [BP + -0x31]
  00b5:0915  MOV byte ptr [BP + -0x2f],AL
  00b5:0918  INC word ptr [BP + -0x2a]
  00b5:091b  JMP 0x00b5:0693
  00b5:091e  MOV AX,0x2
  00b5:0921  MOV SP,BP
  00b5:0923  POP BP
  00b5:0924  RET 0x8

FUN_00b5_0927:
  00b5:0927  PUSH BP
  00b5:0928  MOV BP,SP
  00b5:092a  SUB SP,0x60
  00b5:092d  MOV AX,0x0
  00b5:0930  MOV DX,AX
  00b5:0932  MOV word ptr [BP + -0x4],AX
  00b5:0935  MOV word ptr [BP + -0x2],DX
  00b5:0938  LES BX,[BP + 0x8]
  00b5:093b  PUSH ES
  00b5:093c  PUSH BX
  00b5:093d  LEA AX,[BP + -0x60]
  00b5:0940  PUSH SS
  00b5:0941  PUSH AX
  00b5:0942  CALLF 0x007f:0306
  00b5:0947  MOV word ptr [BP + -0x22],AX
  00b5:094a  CMP AX,-0x1
  00b5:094d  JG 0x00b5:0952
  00b5:094f  JMP 0x00b5:0cc4
  00b5:0952  MOV byte ptr [BP + -0x24],0x0
  00b5:0956  LES BX,[BP + 0x4]
  00b5:0959  MOV AX,word ptr ES:[BX + 0x1c]
  00b5:095d  MOV word ptr [BP + -0x28],AX
  00b5:0960  LES BX,ES:[BX]
  00b5:0963  PUSH ES
  00b5:0964  PUSH BX
  00b5:0965  LEA AX,[BP + -0x20]
  00b5:0968  PUSH SS
  00b5:0969  PUSH AX
  00b5:096a  CALLF 0x01ca:0002
  00b5:096f  MOV word ptr [BP + -0x1e],0x0
  00b5:0974  MOV AX,word ptr [BP + -0x20]
  00b5:0977  OR AX,AX
  00b5:0979  JNZ 0x00b5:097e
  00b5:097b  JMP 0x00b5:0ca7
  00b5:097e  DEC AX
  00b5:097f  MOV word ptr [BP + -0x20],AX
  00b5:0982  LES BX,[BP + 0x4]
  00b5:0985  LES BX,ES:[BX]
  00b5:0988  PUSH ES
  00b5:0989  PUSH BX
  00b5:098a  LEA CX,[BP + -0xc]
  00b5:098d  PUSH SS
  00b5:098e  PUSH CX
  00b5:098f  PUSH AX
  00b5:0990  CALLF 0x01ba:0002
  00b5:0995  MOV word ptr [BP + -0x22],AX
  00b5:0998  CMP AX,-0x1
  00b5:099b  JLE 0x00b5:09f6
  00b5:099d  LES BX,[BP + -0xc]
  00b5:09a0  LES BX,ES:[BX]
  00b5:09a3  MOV word ptr [BP + -0x10],BX
  00b5:09a6  MOV word ptr [BP + -0xe],ES
  00b5:09a9  CMP word ptr [BP + -0x1e],0x0
  00b5:09ad  JZ 0x00b5:09b2
  00b5:09af  JMP 0x00b5:0b58
  00b5:09b2  LES AX,[BP + 0x8]
  00b5:09b5  MOV word ptr [BP + -0x8],AX
  00b5:09b8  MOV word ptr [BP + -0x6],ES
  00b5:09bb  LES BX,[BP + 0x4]
  00b5:09be  LES BX,ES:[BX + 0x4]
  00b5:09c2  PUSH ES
  00b5:09c3  PUSH BX
  00b5:09c4  LEA AX,[BP + -0x4]
  00b5:09c7  PUSH SS
  00b5:09c8  PUSH AX
  00b5:09c9  LES BX,[BP + -0x10]
  00b5:09cc  LEA AX,[BX + 0x3]
  00b5:09cf  PUSH ES
  00b5:09d0  PUSH AX
  00b5:09d1  LES BX,[BP + -0x8]
  00b5:09d4  LEA AX,[BX + 0x8]
  00b5:09d7  PUSH ES
  00b5:09d8  PUSH AX
  00b5:09d9  LES BX,[BP + -0x8]
  00b5:09dc  PUSH ES
  00b5:09dd  PUSH BX
  00b5:09de  CALLF 0x01e2:0026
  00b5:09e3  PUSH AX
  00b5:09e4  MOV AX,0x2
  00b5:09e7  PUSH AX
  00b5:09e8  MOV AL,0xff
  00b5:09ea  PUSH AX
  00b5:09eb  CALLF 0x01cc:0002
  00b5:09f0  MOV word ptr [BP + -0x22],AX
  00b5:09f3  CMP AX,-0x1
  00b5:09f6  JLE 0x00b5:0a72
  00b5:09f8  LES BX,[BP + -0x4]
  00b5:09fb  MOV AX,word ptr ES:[BX + 0xa]
  00b5:09ff  MOV word ptr [BP + -0x1e],AX
  00b5:0a02  MOV AL,byte ptr ES:[BX + 0xc]
  00b5:0a06  MOV byte ptr [BP + -0x25],AL
  00b5:0a09  LES SI,[BP + -0xc]
  00b5:0a0c  MOV AL,byte ptr ES:[SI + 0x16]
  00b5:0a10  RCR AL,0x1
  00b5:0a12  JC 0x00b5:0a17
  00b5:0a14  JMP 0x00b5:0ab0
  00b5:0a17  LES BX,[BP + 0x8]
  00b5:0a1a  PUSH ES
  00b5:0a1b  PUSH BX
  00b5:0a1c  LES BX,[BP + -0xc]
  00b5:0a1f  LES BX,ES:[BX]
  00b5:0a22  PUSH ES
  00b5:0a23  PUSH BX
  00b5:0a24  LES BX,[BP + -0x4]
  00b5:0a27  PUSH ES
  00b5:0a28  PUSH BX
  00b5:0a29  MOV AX,0xff
  00b5:0a2c  PUSH AX
  00b5:0a2d  CALLF 0x015c:02b0
  00b5:0a32  MOV word ptr [BP + -0x22],AX
  00b5:0a35  LES BX,[BP + 0x8]
  00b5:0a38  PUSH ES
  00b5:0a39  PUSH BX
  00b5:0a3a  LES BX,[BP + -0x4]
  00b5:0a3d  LES BX,ES:[BX]
  00b5:0a40  PUSH ES
  00b5:0a41  PUSH BX
  00b5:0a42  LES BX,[BP + 0x4]
  00b5:0a45  PUSH word ptr ES:[BX + 0x18]
  00b5:0a49  PUSH word ptr ES:[BX + 0x1a]
  00b5:0a4d  CALLF 0x0176:0002
  00b5:0a52  LES BX,[BP + 0x8]
  00b5:0a55  PUSH ES
  00b5:0a56  PUSH BX
  00b5:0a57  LES BX,[BP + -0x4]
  00b5:0a5a  LES BX,ES:[BX]
  00b5:0a5d  PUSH ES
  00b5:0a5e  PUSH BX
  00b5:0a5f  LES BX,[BP + -0x4]
  00b5:0a62  LEA AX,[BX + 0x4]
  00b5:0a65  PUSH ES
  00b5:0a66  PUSH AX
  00b5:0a67  CALLF 0x012a:0002
  00b5:0a6c  MOV word ptr [BP + -0x22],AX
  00b5:0a6f  CMP AX,-0x1
  00b5:0a72  JLE 0x00b5:0aab
  00b5:0a74  LES BX,[BP + 0x8]
  00b5:0a77  PUSH ES
  00b5:0a78  PUSH BX
  00b5:0a79  LES BX,[BP + -0x4]
  00b5:0a7c  LES BX,ES:[BX]
  00b5:0a7f  PUSH ES
  00b5:0a80  PUSH BX
  00b5:0a81  LES BX,[BP + -0xc]
  00b5:0a84  LES BX,ES:[BX]
  00b5:0a87  PUSH ES
  00b5:0a88  PUSH BX
  00b5:0a89  LES BX,[BP + -0x4]
  00b5:0a8c  LES BX,ES:[BX + 0x4]
  00b5:0a90  PUSH ES
  00b5:0a91  PUSH BX
  00b5:0a92  LES BX,[BP + -0xc]
  00b5:0a95  LES BX,ES:[BX + 0x4]
  00b5:0a99  PUSH ES
  00b5:0a9a  PUSH BX
  00b5:0a9b  LEA AX,[BP + -0x28]
  00b5:0a9e  PUSH SS
  00b5:0a9f  PUSH AX
  00b5:0aa0  CALLF 0x01a6:0002
  00b5:0aa5  MOV word ptr [BP + -0x22],AX
  00b5:0aa8  CMP AX,-0x1
  00b5:0aab  JG 0x00b5:0ab0
  00b5:0aad  JMP 0x00b5:0c9b
  00b5:0ab0  LES BX,[BP + -0x4]
  00b5:0ab3  LES AX,ES:[BX]
  00b5:0ab6  MOV DI,ES
  00b5:0ab8  OR DI,AX
  00b5:0aba  JZ 0x00b5:0ad7
  00b5:0abc  LES BX,[BP + 0x8]
  00b5:0abf  PUSH ES
  00b5:0ac0  PUSH BX
  00b5:0ac1  LEA AX,[BP + -0x60]
  00b5:0ac4  PUSH SS
  00b5:0ac5  PUSH AX
  00b5:0ac6  LES BX,[BP + -0x4]
  00b5:0ac9  LES BX,ES:[BX]
  00b5:0acc  PUSH ES
  00b5:0acd  PUSH BX
  00b5:0ace  LES BX,[BP + -0x4]
  00b5:0ad1  LES BX,ES:[BX + 0x4]
  00b5:0ad5  JMP 0x00b5:0b20
  00b5:0ad7  MOV AX,0x0
  00b5:0ada  MOV DX,AX
  00b5:0adc  MOV word ptr [BP + -0x18],AX
  00b5:0adf  MOV word ptr [BP + -0x16],DX
  00b5:0ae2  LES BX,[BP + 0x8]
  00b5:0ae5  PUSH ES
  00b5:0ae6  PUSH BX
  00b5:0ae7  LEA AX,[BP + -0x18]
  00b5:0aea  PUSH SS
  00b5:0aeb  PUSH AX
  00b5:0aec  LES BX,[BP + -0xc]
  00b5:0aef  PUSH word ptr ES:[BX + 0x14]
  00b5:0af3  MOV AL,0xff
  00b5:0af5  PUSH AX
  00b5:0af6  CALLF 0x013e:0002
  00b5:0afb  MOV word ptr [BP + -0x14],BX
  00b5:0afe  MOV word ptr [BP + -0x12],ES
  00b5:0b01  MOV AX,ES
  00b5:0b03  OR AX,BX
  00b5:0b05  JZ 0x00b5:0b29
  00b5:0b07  CMP byte ptr ES:[BX + 0x5],0x4
  00b5:0b0c  JNZ 0x00b5:0b29
  00b5:0b0e  LES BX,[BP + 0x8]
  00b5:0b11  PUSH ES
  00b5:0b12  PUSH BX
  00b5:0b13  LEA AX,[BP + -0x60]
  00b5:0b16  PUSH SS
  00b5:0b17  PUSH AX
  00b5:0b18  LES BX,[BP + -0x14]
  00b5:0b1b  PUSH ES
  00b5:0b1c  PUSH BX
  00b5:0b1d  LES BX,[BP + -0x18]
  00b5:0b20  PUSH ES
  00b5:0b21  PUSH BX
  00b5:0b22  CALLF 0x007f:0d6e
  00b5:0b27  JMP 0x00b5:0b4d
  00b5:0b29  LES BX,[BP + 0x8]
  00b5:0b2c  PUSH ES
  00b5:0b2d  PUSH BX
  00b5:0b2e  LEA AX,[BP + -0x60]
  00b5:0b31  PUSH SS
  00b5:0b32  PUSH AX
  00b5:0b33  LES BX,[BP + -0xc]
  00b5:0b36  LEA AX,[BX + 0x10]
  00b5:0b39  PUSH ES
  00b5:0b3a  PUSH AX
  00b5:0b3b  LES BX,[BP + -0x14]
  00b5:0b3e  PUSH ES
  00b5:0b3f  PUSH BX
  00b5:0b40  LES BX,[BP + -0x18]
  00b5:0b43  PUSH ES
  00b5:0b44  PUSH BX
  00b5:0b45  MOV AL,0x0
  00b5:0b47  PUSH AX
  00b5:0b48  CALLF 0x007f:0f4b
  00b5:0b4d  MOV word ptr [BP + -0x22],AX
  00b5:0b50  MOV AX,word ptr [BP + -0x22]
  00b5:0b53  CMP AX,-0x1
  00b5:0b56  JLE 0x00b5:0bb3
  00b5:0b58  LES BX,[BP + -0xc]
  00b5:0b5b  MOV AL,byte ptr ES:[BX + 0x16]
  00b5:0b5f  RCR AL,0x1
  00b5:0b61  JNC 0x00b5:0b66
  00b5:0b63  JMP 0x00b5:0c68
  00b5:0b66  PUSH ES
  00b5:0b67  LES SI,[BP + 0x4]
  00b5:0b6a  MOV AX,word ptr ES:[SI + 0x18]
  00b5:0b6e  POP ES
  00b5:0b6f  ADD word ptr ES:[BX + 0xc],AX
  00b5:0b73  LES BX,[BP + 0x4]
  00b5:0b76  MOV AX,word ptr ES:[BX + 0x1a]
  00b5:0b7a  LES BX,[BP + -0xc]
  00b5:0b7d  ADD word ptr ES:[BX + 0xe],AX
  00b5:0b81  LES BX,[BP + 0x8]
  00b5:0b84  PUSH ES
  00b5:0b85  PUSH BX
  00b5:0b86  LEA AX,[BP + -0x60]
  00b5:0b89  PUSH SS
  00b5:0b8a  PUSH AX
  00b5:0b8b  LES BX,[BP + -0xc]
  00b5:0b8e  LEA AX,[BX + 0xc]
  00b5:0b91  PUSH ES
  00b5:0b92  PUSH AX
  00b5:0b93  LES BX,[BP + 0x4]
  00b5:0b96  LES BX,ES:[BX + 0x10]
  00b5:0b9a  PUSH ES
  00b5:0b9b  PUSH BX
  00b5:0b9c  LES BX,[BP + 0x4]
  00b5:0b9f  LES BX,ES:[BX + 0x14]
  00b5:0ba3  PUSH ES
  00b5:0ba4  PUSH BX
  00b5:0ba5  MOV AL,0x0
  00b5:0ba7  PUSH AX
  00b5:0ba8  CALLF 0x007f:0f4b
  00b5:0bad  MOV word ptr [BP + -0x22],AX
  00b5:0bb0  CMP AX,-0x1
  00b5:0bb3  JG 0x00b5:0bb8
  00b5:0bb5  JMP 0x00b5:0c9b
  00b5:0bb8  LES AX,[BP + -0x58]
  00b5:0bbb  MOV word ptr [BP + -0x1c],AX
  00b5:0bbe  MOV word ptr [BP + -0x1a],ES
  00b5:0bc1  PUSH ES
  00b5:0bc2  LES BX,[BP + -0xc]
  00b5:0bc5  LES CX,ES:[BX]
  00b5:0bc8  MOV BX,AX
  00b5:0bca  PUSH ES
  00b5:0bcb  MOV ES,word ptr [BP + -0x62]
  00b5:0bce  MOV word ptr ES:[BX + 0x4],CX
  00b5:0bd2  POP DX
  00b5:0bd3  MOV word ptr ES:[BX + 0x6],DX
  00b5:0bd7  LES BX,[BP + -0xc]
  00b5:0bda  LES AX,ES:[BX + 0x4]
  00b5:0bde  PUSH ES
  00b5:0bdf  LES BX,[BP + -0x1c]
  00b5:0be2  MOV word ptr ES:[BX + 0x8],AX
  00b5:0be6  POP DX
  00b5:0be7  MOV word ptr ES:[BX + 0xa],DX
  00b5:0beb  LES BX,[BP + -0xc]
  00b5:0bee  LES AX,ES:[BX + 0x8]
  00b5:0bf2  PUSH ES
  00b5:0bf3  LES BX,[BP + -0x1c]
  00b5:0bf6  MOV word ptr ES:[BX + 0xc],AX
  00b5:0bfa  POP DX
  00b5:0bfb  MOV word ptr ES:[BX + 0xe],DX
  00b5:0bff  LES BX,[BP + -0xc]
  00b5:0c02  MOV AL,byte ptr ES:[BX + 0x17]
  00b5:0c06  LES BX,[BP + -0x1c]
  00b5:0c09  MOV byte ptr ES:[BX + 0x13],AL
  00b5:0c0d  LES BX,[BP + 0x4]
  00b5:0c10  MOV AX,word ptr ES:[BX + 0x18]
  00b5:0c14  LES BX,[BP + -0x1c]
  00b5:0c17  MOV word ptr ES:[BX + 0x44],AX
  00b5:0c1b  LES BX,[BP + 0x4]
  00b5:0c1e  MOV AX,word ptr ES:[BX + 0x1a]
  00b5:0c22  LES BX,[BP + -0x1c]
  00b5:0c25  MOV word ptr ES:[BX + 0x46],AX
  00b5:0c29  LES BX,[BP + -0x1c]
  00b5:0c2c  MOV byte ptr ES:[BX + 0x16],0x0
  00b5:0c31  LES BX,[BP + 0x8]
  00b5:0c34  PUSH ES
  00b5:0c35  PUSH BX
  00b5:0c36  LEA AX,[BP + -0x60]
  00b5:0c39  PUSH SS
  00b5:0c3a  PUSH AX
  00b5:0c3b  CALLF 0x0081:0e41
  00b5:0c40  MOV word ptr [BP + -0x22],AX
  00b5:0c43  CMP AX,-0x1
  00b5:0c46  POP CX
  00b5:0c47  JLE 0x00b5:0c9b
  00b5:0c49  LES AX,[BP + -0x4c]
  00b5:0c4c  PUSH ES
  00b5:0c4d  LES BX,[BP + -0x4]
  00b5:0c50  MOV word ptr ES:[BX],AX
  00b5:0c53  POP DX
  00b5:0c54  MOV word ptr ES:[BX + 0x2],DX
  00b5:0c58  LES AX,[BP + -0x48]
  00b5:0c5b  PUSH ES
  00b5:0c5c  LES BX,[BP + -0x4]
  00b5:0c5f  MOV word ptr ES:[BX + 0x4],AX
  00b5:0c63  POP DX
  00b5:0c64  MOV word ptr ES:[BX + 0x6],DX
  00b5:0c68  DEC word ptr [BP + -0x1e]
  00b5:0c6b  JZ 0x00b5:0c70
  00b5:0c6d  JMP 0x00b5:0974
  00b5:0c70  LES BX,[BP + 0x8]
  00b5:0c73  PUSH ES
  00b5:0c74  PUSH BX
  00b5:0c75  LEA AX,[BP + -0x60]
  00b5:0c78  PUSH SS
  00b5:0c79  PUSH AX
  00b5:0c7a  LES BX,[BP + -0x4]
  00b5:0c7d  LES BX,ES:[BX]
  00b5:0c80  PUSH ES
  00b5:0c81  PUSH BX
  00b5:0c82  LES BX,[BP + -0x4]
  00b5:0c85  LES BX,ES:[BX + 0x4]
  00b5:0c89  PUSH ES
  00b5:0c8a  PUSH BX
  00b5:0c8b  CALLF 0x007f:0d6e
  00b5:0c90  MOV word ptr [BP + -0x22],AX
  00b5:0c93  CMP AX,-0x1
  00b5:0c96  JLE 0x00b5:0c9b
  00b5:0c98  JMP 0x00b5:0974
  00b5:0c9b  LES BX,[BP + 0x8]
  00b5:0c9e  PUSH ES
  00b5:0c9f  PUSH BX
  00b5:0ca0  LEA CX,[BP + -0x60]
  00b5:0ca3  PUSH SS
  00b5:0ca4  PUSH CX
  00b5:0ca5  JMP 0x00b5:0cbe
  00b5:0ca7  MOV AX,word ptr [BP + -0x28]
  00b5:0caa  LES BX,[BP + 0x4]
  00b5:0cad  MOV word ptr ES:[BX + 0x1c],AX
  00b5:0cb1  LES BX,[BP + 0x8]
  00b5:0cb4  PUSH ES
  00b5:0cb5  PUSH BX
  00b5:0cb6  LEA AX,[BP + -0x60]
  00b5:0cb9  PUSH SS
  00b5:0cba  PUSH AX
  00b5:0cbb  MOV AX,0x2
  00b5:0cbe  PUSH AX
  00b5:0cbf  CALLF 0x007f:052d
  00b5:0cc4  MOV SP,BP
  00b5:0cc6  POP BP
  00b5:0cc7  RET 0x8

DEWSTR_09_MAY_84_0cca:
  00b5:0cca  PUSH DS
  00b5:0ccb  MOV DS,word ptr CS:[0x0]
  00b5:0cd0  PUSH BP
  00b5:0cd1  MOV BP,SP
  00b5:0cd3  SUB SP,0x56
  00b5:0cd6  LES BX,[BP + 0xc]
  00b5:0cd9  CMP byte ptr ES:[BX + 0x5],0x3
  00b5:0cde  JNZ 0x00b5:0ce6
  00b5:0ce0  MOV AX,0x2
  00b5:0ce3  JMP 0x00b5:0e7c
  00b5:0ce6  LES BX,[BP + 0x10]
  00b5:0ce9  LES AX,ES:[BX + 0x2]
  00b5:0ced  MOV word ptr [BP + -0x4],AX
  00b5:0cf0  MOV word ptr [BP + -0x2],ES
  00b5:0cf3  LES BX,[BP + 0x10]
  00b5:0cf6  LEA AX,[BX + 0x9c]
  00b5:0cfa  MOV word ptr [BP + -0x8],AX
  00b5:0cfd  MOV word ptr [BP + -0x6],ES
  00b5:0d00  LES AX,[BP + 0x10]
  00b5:0d03  MOV word ptr [BP + -0xc],AX
  00b5:0d06  MOV word ptr [BP + -0xa],ES
  00b5:0d09  MOV AL,0x0
  00b5:0d0b  LEA DI,[BP + -0x2e]
  00b5:0d0e  MOV CX,0x20
  00b5:0d11  PUSH SS
  00b5:0d12  POP ES
  00b5:0d13  CLD
  00b5:0d14  STOSB.REP ES:DI
  00b5:0d16  LES BX,[BP + -0x4]
  00b5:0d19  MOV AL,byte ptr ES:[BX + 0x3]
  00b5:0d1d  MOV byte ptr [BP + -0xf],AL
  00b5:0d20  LEA AX,[BP + -0x42]
  00b5:0d23  MOV word ptr [BP + -0x2e],AX
  00b5:0d26  MOV word ptr [BP + -0x2c],SS
  00b5:0d29  LEA CX,[BP + -0x56]
  00b5:0d2c  MOV word ptr [BP + -0x2a],CX
  00b5:0d2f  MOV word ptr [BP + -0x28],SS
  00b5:0d32  LES BX,[BP + -0x8]
  00b5:0d35  MOV CX,word ptr ES:[BX + 0x8]
  00b5:0d39  MOV word ptr [BP + -0x12],CX
  00b5:0d3c  PUSH SS
  00b5:0d3d  PUSH AX
  00b5:0d3e  MOV AX,0x18
  00b5:0d41  PUSH AX
  00b5:0d42  MOV AX,0x0
  00b5:0d45  PUSH AX
  00b5:0d46  MOV AX,0x14
  00b5:0d49  PUSH AX
  00b5:0d4a  MOV AX,0x32
  00b5:0d4d  PUSH AX
  00b5:0d4e  MOV AX,0x1f4
  00b5:0d51  PUSH AX
  00b5:0d52  CALLF 0x01b2:0002
  00b5:0d57  MOV word ptr [BP + -0xe],AX
  00b5:0d5a  CMP AX,-0x1
  00b5:0d5d  JLE 0x00b5:0ce3
  00b5:0d5f  LES BX,[BP + -0x2a]
  00b5:0d62  PUSH ES
  00b5:0d63  PUSH BX
  00b5:0d64  MOV AX,0xe
  00b5:0d67  PUSH AX
  00b5:0d68  MOV AX,0x0
  00b5:0d6b  PUSH AX
  00b5:0d6c  MOV AX,0xa
  00b5:0d6f  PUSH AX
  00b5:0d70  PUSH AX
  00b5:0d71  MOV AX,0x1f4
  00b5:0d74  PUSH AX
  00b5:0d75  CALLF 0x01b2:0002
  00b5:0d7a  MOV word ptr [BP + -0xe],AX
  00b5:0d7d  CMP AX,-0x1
  00b5:0d80  JLE 0x00b5:0deb
  00b5:0d82  LES BX,[BP + -0x2e]
  00b5:0d85  PUSH ES
  00b5:0d86  PUSH BX
  00b5:0d87  CALLF 0x01be:0002
  00b5:0d8c  LES BX,[BP + -0x2a]
  00b5:0d8f  PUSH ES
  00b5:0d90  PUSH BX
  00b5:0d91  CALLF 0x01be:0002
  00b5:0d96  LES AX,[BP + 0xc]
  00b5:0d99  MOV word ptr [BP + -0x26],AX
  00b5:0d9c  MOV word ptr [BP + -0x24],ES
  00b5:0d9f  LES BX,[BP + 0x10]
  00b5:0da2  PUSH ES
  00b5:0da3  PUSH BX
  00b5:0da4  LES BX,[BP + 0xc]
  00b5:0da7  PUSH ES
  00b5:0da8  PUSH BX
  00b5:0da9  LEA AX,[BP + -0x22]
  00b5:0dac  PUSH SS
  00b5:0dad  PUSH AX
  00b5:0dae  CALLF 0x012a:0002
  00b5:0db3  MOV word ptr [BP + -0xe],AX
  00b5:0db6  LES BX,[BP + 0x10]
  00b5:0db9  PUSH ES
  00b5:0dba  PUSH BX
  00b5:0dbb  LES BX,[BP + 0xc]
  00b5:0dbe  PUSH ES
  00b5:0dbf  PUSH BX
  00b5:0dc0  LEA AX,[BP + -0x1e]
  00b5:0dc3  PUSH SS
  00b5:0dc4  PUSH AX
  00b5:0dc5  MOV AX,0xff
  00b5:0dc8  PUSH AX
  00b5:0dc9  CALLF 0x015c:02b0
  00b5:0dce  MOV word ptr [BP + -0xe],AX
  00b5:0dd1  LES BX,[BP + 0x10]
  00b5:0dd4  PUSH ES
  00b5:0dd5  PUSH BX
  00b5:0dd6  LES BX,[BP + -0x1e]
  00b5:0dd9  PUSH ES
  00b5:0dda  PUSH BX
  00b5:0ddb  LEA AX,[BP + -0x1a]
  00b5:0dde  PUSH SS
  00b5:0ddf  PUSH AX
  00b5:0de0  CALLF 0x012a:0002
  00b5:0de5  MOV word ptr [BP + -0xe],AX
  00b5:0de8  CMP AX,-0x1
  00b5:0deb  JLE 0x00b5:0e20
  00b5:0ded  LES BX,[BP + 0x8]
  00b5:0df0  MOV AX,word ptr ES:[BX]
  00b5:0df3  MOV word ptr [BP + -0x16],AX
  00b5:0df6  MOV CX,word ptr ES:[BX + 0x2]
  00b5:0dfa  MOV word ptr [BP + -0x14],CX
  00b5:0dfd  LES BX,[BP + -0x1e]
  00b5:0e00  PUSH ES
  00b5:0e01  PUSH BX
  00b5:0e02  PUSH AX
  00b5:0e03  PUSH CX
  00b5:0e04  CALLF 0x015a:0002
  00b5:0e09  MOV byte ptr [BP + -0x10],0x3
  00b5:0e0d  LES BX,[BP + 0x10]
  00b5:0e10  PUSH ES
  00b5:0e11  PUSH BX
  00b5:0e12  LEA AX,[BP + -0x2e]
  00b5:0e15  PUSH SS
  00b5:0e16  PUSH AX
  00b5:0e17  CALL 0x00b5:0487
  00b5:0e1a  MOV word ptr [BP + -0xe],AX
  00b5:0e1d  CMP AX,-0x1
  00b5:0e20  JLE 0x00b5:0e6e
  00b5:0e22  LES BX,[BP + 0xc]
  00b5:0e25  MOV AL,0x4
  00b5:0e27  CMP byte ptr ES:[BX + 0x5],AL
  00b5:0e2b  JZ 0x00b5:0e45
  00b5:0e2d  MOV byte ptr [BP + -0x10],AL
  00b5:0e30  LES BX,[BP + 0x10]
  00b5:0e33  PUSH ES
  00b5:0e34  PUSH BX
  00b5:0e35  LEA AX,[BP + -0x2e]
  00b5:0e38  PUSH SS
  00b5:0e39  PUSH AX
  00b5:0e3a  CALL 0x00b5:0487
  00b5:0e3d  MOV word ptr [BP + -0xe],AX
  00b5:0e40  CMP AX,-0x1
  00b5:0e43  JLE 0x00b5:0e6e
  00b5:0e45  MOV byte ptr [BP + -0x10],0xff
  00b5:0e49  LES BX,[BP + 0x10]
  00b5:0e4c  PUSH ES
  00b5:0e4d  PUSH BX
  00b5:0e4e  LEA AX,[BP + -0x2e]
  00b5:0e51  PUSH SS
  00b5:0e52  PUSH AX
  00b5:0e53  CALL 0x00b5:0634
  00b5:0e56  MOV word ptr [BP + -0xe],AX
  00b5:0e59  CMP AX,-0x1
  00b5:0e5c  JLE 0x00b5:0e6e
  00b5:0e5e  LES BX,[BP + 0x10]
  00b5:0e61  PUSH ES
  00b5:0e62  PUSH BX
  00b5:0e63  LEA AX,[BP + -0x2e]
  00b5:0e66  PUSH SS
  00b5:0e67  PUSH AX
  00b5:0e68  CALL 0x00b5:0927
  00b5:0e6b  MOV word ptr [BP + -0xe],AX
  00b5:0e6e  LES BX,[BP + 0x10]
  00b5:0e71  PUSH ES
  00b5:0e72  PUSH BX
  00b5:0e73  LEA CX,[BP + -0x2e]
  00b5:0e76  PUSH SS
  00b5:0e77  PUSH CX
  00b5:0e78  PUSH AX
  00b5:0e79  CALL 0x00b5:03d5
  00b5:0e7c  MOV SP,BP
  00b5:0e7e  POP BP
  00b5:0e7f  POP DS
  00b5:0e80  RETF 0xc
