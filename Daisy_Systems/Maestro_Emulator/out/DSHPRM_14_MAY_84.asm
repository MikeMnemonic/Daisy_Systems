
FUN_00c7_0002:
  00c7:0002  PUSH BP
  00c7:0003  MOV BP,SP
  00c7:0005  LES BX,[BP + 0x14]
  00c7:0008  CMP word ptr ES:[BX + 0x18],0x1
  00c7:000e  JNZ 0x00c7:0013
  00c7:0010  JMP 0x00c7:008b
  00c7:0013  MOV AX,word ptr [BP + 0xe]
  00c7:0016  ADD AX,word ptr [BP + 0xa]
  00c7:0019  DEC AX
  00c7:001a  LES BX,[BP + 0x14]
  00c7:001d  XOR DX,DX
  00c7:001f  DIV word ptr ES:[BX + 0x18]
  00c7:0023  LES BX,[BP + 0x14]
  00c7:0026  MUL word ptr ES:[BX + 0x18]
  00c7:002a  MOV word ptr [0x8],AX
  00c7:002e  MOV AX,word ptr [BP + 0xe]
  00c7:0031  LES BX,[BP + 0x14]
  00c7:0034  XOR DX,DX
  00c7:0036  DIV word ptr ES:[BX + 0x18]
  00c7:003a  LES BX,[BP + 0x14]
  00c7:003d  MUL word ptr ES:[BX + 0x18]
  00c7:0041  MOV word ptr [BP + 0xe],AX
  00c7:0044  MOV AX,word ptr [0x8]
  00c7:0048  SUB AX,word ptr [BP + 0xe]
  00c7:004b  INC AX
  00c7:004c  MOV word ptr [BP + 0xa],AX
  00c7:004f  MOV AX,word ptr [BP + 0xc]
  00c7:0052  ADD AX,word ptr [BP + 0x8]
  00c7:0055  DEC AX
  00c7:0056  LES BX,[BP + 0x14]
  00c7:0059  XOR DX,DX
  00c7:005b  DIV word ptr ES:[BX + 0x18]
  00c7:005f  LES BX,[BP + 0x14]
  00c7:0062  MUL word ptr ES:[BX + 0x18]
  00c7:0066  MOV word ptr [0x8],AX
  00c7:006a  MOV AX,word ptr [BP + 0xc]
  00c7:006d  LES BX,[BP + 0x14]
  00c7:0070  XOR DX,DX
  00c7:0072  DIV word ptr ES:[BX + 0x18]
  00c7:0076  LES BX,[BP + 0x14]
  00c7:0079  MUL word ptr ES:[BX + 0x18]
  00c7:007d  MOV word ptr [BP + 0xc],AX
  00c7:0080  MOV AX,word ptr [0x8]
  00c7:0084  SUB AX,word ptr [BP + 0xc]
  00c7:0087  INC AX
  00c7:0088  MOV word ptr [BP + 0x8],AX
  00c7:008b  LES BX,[BP + 0x10]
  00c7:008e  MOV AX,word ptr ES:[BX + 0x4]
  00c7:0092  CMP AX,word ptr [BP + 0xe]
  00c7:0095  MOV AL,0xff
  00c7:0097  JBE 0x00c7:009a
  00c7:0099  INC AX
  00c7:009a  MOV CX,word ptr [BP + 0xe]
  00c7:009d  ADD CX,word ptr [BP + 0xa]
  00c7:00a0  LES BX,[BP + 0x10]
  00c7:00a3  CMP CX,word ptr ES:[BX]
  00c7:00a6  MOV CL,0xff
  00c7:00a8  JBE 0x00c7:00ab
  00c7:00aa  INC CX
  00c7:00ab  OR AL,CL
  00c7:00ad  LES BX,[BP + 0x10]
  00c7:00b0  MOV CX,word ptr ES:[BX + 0x6]
  00c7:00b4  CMP CX,word ptr [BP + 0xc]
  00c7:00b7  MOV CL,0xff
  00c7:00b9  JBE 0x00c7:00bc
  00c7:00bb  INC CX
  00c7:00bc  OR AL,CL
  00c7:00be  MOV CX,word ptr [BP + 0xc]
  00c7:00c1  ADD CX,word ptr [BP + 0x8]
  00c7:00c4  LES BX,[BP + 0x10]
  00c7:00c7  CMP CX,word ptr ES:[BX + 0x2]
  00c7:00cb  MOV CL,0xff
  00c7:00cd  JBE 0x00c7:00d0
  00c7:00cf  INC CX
  00c7:00d0  OR AL,CL
  00c7:00d2  RCR AL,0x1
  00c7:00d4  JC 0x00c7:00d9
  00c7:00d6  JMP 0x00c7:00df
  00c7:00d9  MOV AL,0x0
  00c7:00db  POP BP
  00c7:00dc  RET 0x14
  00c7:00df  LES BX,[BP + 0x10]
  00c7:00e2  MOV AX,word ptr ES:[BX]
  00c7:00e5  CMP AX,word ptr [BP + 0xe]
  00c7:00e8  JA 0x00c7:00ed
  00c7:00ea  JMP 0x00c7:00ff
  00c7:00ed  LES BX,[BP + 0x10]
  00c7:00f0  MOV AX,word ptr ES:[BX]
  00c7:00f3  MOV word ptr [0x0],AX
  00c7:00f7  MOV byte ptr [0x60],0x0
  00c7:00fc  JMP 0x00c7:010b
  00c7:00ff  MOV AX,word ptr [BP + 0xe]
  00c7:0102  MOV word ptr [0x0],AX
  00c7:0106  MOV byte ptr [0x60],0x1
  00c7:010b  CMP word ptr [BP + 0xa],0x0
  00c7:010f  JZ 0x00c7:0114
  00c7:0111  JMP 0x00c7:011f
  00c7:0114  MOV AX,word ptr [0x0]
  00c7:0118  MOV word ptr [0x4],AX
  00c7:011c  JMP 0x00c7:0156
  00c7:011f  MOV AX,word ptr [BP + 0xe]
  00c7:0122  ADD AX,word ptr [BP + 0xa]
  00c7:0125  LES BX,[BP + 0x10]
  00c7:0128  CMP AX,word ptr ES:[BX + 0x4]
  00c7:012c  JA 0x00c7:0131
  00c7:012e  JMP 0x00c7:0140
  00c7:0131  LES BX,[BP + 0x10]
  00c7:0134  MOV AX,word ptr ES:[BX + 0x4]
  00c7:0138  DEC AX
  00c7:0139  MOV word ptr [0x4],AX
  00c7:013d  JMP 0x00c7:0156
  00c7:0140  MOV AX,word ptr [BP + 0xe]
  00c7:0143  ADD AX,word ptr [BP + 0xa]
  00c7:0146  DEC AX
  00c7:0147  MOV word ptr [0x4],AX
  00c7:014b  MOV AL,byte ptr [0x60]
  00c7:014f  OR AL,0x2
  00c7:0152  MOV byte ptr [0x60],AL
  00c7:0156  LES BX,[BP + 0x10]
  00c7:0159  MOV AX,word ptr ES:[BX + 0x2]
  00c7:015d  CMP AX,word ptr [BP + 0xc]
  00c7:0160  JA 0x00c7:0165
  00c7:0162  JMP 0x00c7:0173
  00c7:0165  LES BX,[BP + 0x10]
  00c7:0168  MOV AX,word ptr ES:[BX + 0x2]
  00c7:016c  MOV word ptr [0x2],AX
  00c7:0170  JMP 0x00c7:0185
  00c7:0173  MOV AX,word ptr [BP + 0xc]
  00c7:0176  MOV word ptr [0x2],AX
  00c7:017a  MOV AL,byte ptr [0x60]
  00c7:017e  OR AL,0x8
  00c7:0181  MOV byte ptr [0x60],AL
  00c7:0185  CMP word ptr [BP + 0x8],0x0
  00c7:0189  JZ 0x00c7:018e
  00c7:018b  JMP 0x00c7:0199
  00c7:018e  MOV AX,word ptr [0x2]
  00c7:0192  MOV word ptr [0x6],AX
  00c7:0196  JMP 0x00c7:01d0
  00c7:0199  MOV AX,word ptr [BP + 0xc]
  00c7:019c  ADD AX,word ptr [BP + 0x8]
  00c7:019f  LES BX,[BP + 0x10]
  00c7:01a2  CMP AX,word ptr ES:[BX + 0x6]
  00c7:01a6  JA 0x00c7:01ab
  00c7:01a8  JMP 0x00c7:01ba
  00c7:01ab  LES BX,[BP + 0x10]
  00c7:01ae  MOV AX,word ptr ES:[BX + 0x6]
  00c7:01b2  DEC AX
  00c7:01b3  MOV word ptr [0x6],AX
  00c7:01b7  JMP 0x00c7:01d0
  00c7:01ba  MOV AX,word ptr [BP + 0xc]
  00c7:01bd  ADD AX,word ptr [BP + 0x8]
  00c7:01c0  DEC AX
  00c7:01c1  MOV word ptr [0x6],AX
  00c7:01c5  MOV AL,byte ptr [0x60]
  00c7:01c9  OR AL,0x4
  00c7:01cc  MOV byte ptr [0x60],AL
  00c7:01d0  MOV AX,word ptr [0x0]
  00c7:01d4  LES BX,[BP + 0x14]
  00c7:01d7  SUB AX,word ptr ES:[BX + 0x22]
  00c7:01db  LES BX,[BP + 0x14]
  00c7:01de  XOR DX,DX
  00c7:01e0  DIV word ptr ES:[BX + 0x18]
  00c7:01e4  LES BX,[BP + 0x14]
  00c7:01e7  ADD AX,word ptr ES:[BX + 0x2a]
  00c7:01eb  LES BX,[BP + 0x4]
  00c7:01ee  MOV word ptr ES:[BX],AX
  00c7:01f1  MOV AX,word ptr [0x4]
  00c7:01f5  LES BX,[BP + 0x14]
  00c7:01f8  SUB AX,word ptr ES:[BX + 0x22]
  00c7:01fc  LES BX,[BP + 0x14]
  00c7:01ff  XOR DX,DX
  00c7:0201  DIV word ptr ES:[BX + 0x18]
  00c7:0205  LES BX,[BP + 0x14]
  00c7:0208  ADD AX,word ptr ES:[BX + 0x2a]
  00c7:020c  LES BX,[BP + 0x4]
  00c7:020f  MOV word ptr ES:[BX + 0x4],AX
  00c7:0213  MOV AX,word ptr [0x2]
  00c7:0217  LES BX,[BP + 0x14]
  00c7:021a  SUB AX,word ptr ES:[BX + 0x24]
  00c7:021e  LES BX,[BP + 0x14]
  00c7:0221  XOR DX,DX
  00c7:0223  DIV word ptr ES:[BX + 0x18]
  00c7:0227  LES BX,[BP + 0x14]
  00c7:022a  ADD AX,word ptr ES:[BX + 0x2c]
  00c7:022e  LES BX,[BP + 0x4]
  00c7:0231  MOV word ptr ES:[BX + 0x2],AX
  00c7:0235  MOV AX,word ptr [0x6]
  00c7:0239  LES BX,[BP + 0x14]
  00c7:023c  SUB AX,word ptr ES:[BX + 0x24]
  00c7:0240  LES BX,[BP + 0x14]
  00c7:0243  XOR DX,DX
  00c7:0245  DIV word ptr ES:[BX + 0x18]
  00c7:0249  LES BX,[BP + 0x14]
  00c7:024c  ADD AX,word ptr ES:[BX + 0x2c]
  00c7:0250  LES BX,[BP + 0x4]
  00c7:0253  MOV word ptr ES:[BX + 0x6],AX
  00c7:0257  CMP byte ptr [0x60],0x0
  00c7:025c  JZ 0x00c7:0261
  00c7:025e  JMP 0x00c7:0267
  00c7:0261  MOV AL,0x0
  00c7:0263  POP BP
  00c7:0264  RET 0x14
  00c7:0267  LES BX,[BP + 0x4]
  00c7:026a  MOV AX,word ptr ES:[BX + 0x2]
  00c7:026e  LES BX,[BP + 0x4]
  00c7:0271  CMP AX,word ptr ES:[BX + 0x6]
  00c7:0275  JZ 0x00c7:027a
  00c7:0277  JMP 0x00c7:028f
  00c7:027a  TEST byte ptr [0x60],0x8
  00c7:027f  JNZ 0x00c7:0284
  00c7:0281  JMP 0x00c7:028f
  00c7:0284  MOV AL,byte ptr [0x60]
  00c7:0288  AND AL,0xfb
  00c7:028b  MOV byte ptr [0x60],AL
  00c7:028f  LES BX,[BP + 0x4]
  00c7:0292  MOV AX,word ptr ES:[BX]
  00c7:0295  LES BX,[BP + 0x4]
  00c7:0298  CMP AX,word ptr ES:[BX + 0x4]
  00c7:029c  JZ 0x00c7:02a1
  00c7:029e  JMP 0x00c7:02b6
  00c7:02a1  TEST byte ptr [0x60],0x2
  00c7:02a6  JNZ 0x00c7:02ab
  00c7:02a8  JMP 0x00c7:02b6
  00c7:02ab  MOV AL,byte ptr [0x60]
  00c7:02af  AND AL,0xfe
  00c7:02b2  MOV byte ptr [0x60],AL
  00c7:02b6  MOV AL,byte ptr [0x60]
  00c7:02ba  POP BP
  00c7:02bb  RET 0x14

FUN_00c7_02be:
  00c7:02be  PUSH BP
  00c7:02bf  MOV BP,SP
  00c7:02c1  LES BX,[BP + 0x6]
  00c7:02c4  MOV AX,word ptr ES:[BX + 0x4]
  00c7:02c8  LES BX,[BP + 0x6]
  00c7:02cb  SUB AX,word ptr ES:[BX]
  00c7:02ce  INC AX
  00c7:02cf  MOV word ptr [0x10],AX
  00c7:02d3  LES BX,[BP + 0x6]
  00c7:02d6  MOV AX,word ptr ES:[BX + 0x6]
  00c7:02da  LES BX,[BP + 0x6]
  00c7:02dd  SUB AX,word ptr ES:[BX + 0x2]
  00c7:02e1  INC AX
  00c7:02e2  MOV word ptr [0x12],AX
  00c7:02e6  TEST byte ptr [BP + 0x4],0x4
  00c7:02ea  JNZ 0x00c7:02ef
  00c7:02ec  JMP 0x00c7:02f8
  00c7:02ef  MOV AX,word ptr [0x12]
  00c7:02f3  DEC AX
  00c7:02f4  MOV word ptr [0x12],AX
  00c7:02f8  TEST byte ptr [BP + 0x4],0x8
  00c7:02fc  JNZ 0x00c7:0301
  00c7:02fe  JMP 0x00c7:0319
  00c7:0301  MOV AX,word ptr [0x12]
  00c7:0305  DEC AX
  00c7:0306  MOV word ptr [0x12],AX
  00c7:030a  LES BX,[BP + 0x6]
  00c7:030d  MOV AX,word ptr ES:[BX + 0x2]
  00c7:0311  INC AX
  00c7:0312  MOV word ptr [0xa],AX
  00c7:0316  JMP 0x00c7:0324
  00c7:0319  LES BX,[BP + 0x6]
  00c7:031c  MOV AX,word ptr ES:[BX + 0x2]
  00c7:0320  MOV word ptr [0xa],AX
  00c7:0324  TEST byte ptr [BP + 0x4],0x8
  00c7:0328  JNZ 0x00c7:032d
  00c7:032a  JMP 0x00c7:0359
  00c7:032d  MOV AX,word ptr [0x10]
  00c7:0331  MOV word ptr [0xc],AX
  00c7:0335  MOV word ptr [0xe],0x1
  00c7:033b  LES BX,[BP + 0x6]
  00c7:033e  PUSH word ptr ES:[BX]
  00c7:0341  LES BX,[BP + 0x6]
  00c7:0344  PUSH word ptr ES:[BX + 0x2]
  00c7:0348  MOV AL,0x4
  00c7:034a  PUSH AX
  00c7:034b  MOV AX,0x0
  00c7:034e  PUSH AX
  00c7:034f  MOV AX,0xc
  00c7:0352  PUSH DS
  00c7:0353  PUSH AX
  00c7:0354  CALLF 0x01f8:0009
  00c7:0359  TEST byte ptr [BP + 0x4],0x2
  00c7:035d  JNZ 0x00c7:0362
  00c7:035f  JMP 0x00c7:038c
  00c7:0362  MOV word ptr [0xc],0x1
  00c7:0368  MOV AX,word ptr [0x12]
  00c7:036c  MOV word ptr [0xe],AX
  00c7:0370  LES BX,[BP + 0x6]
  00c7:0373  PUSH word ptr ES:[BX + 0x4]
  00c7:0377  PUSH word ptr [0xa]
  00c7:037b  MOV AL,0x4
  00c7:037d  PUSH AX
  00c7:037e  MOV AX,0x0
  00c7:0381  PUSH AX
  00c7:0382  MOV AX,0xc
  00c7:0385  PUSH DS
  00c7:0386  PUSH AX
  00c7:0387  CALLF 0x01f8:0009
  00c7:038c  TEST byte ptr [BP + 0x4],0x1
  00c7:0390  JNZ 0x00c7:0395
  00c7:0392  JMP 0x00c7:03be
  00c7:0395  MOV word ptr [0xc],0x1
  00c7:039b  MOV AX,word ptr [0x12]
  00c7:039f  MOV word ptr [0xe],AX
  00c7:03a3  LES BX,[BP + 0x6]
  00c7:03a6  PUSH word ptr ES:[BX]
  00c7:03a9  PUSH word ptr [0xa]
  00c7:03ad  MOV AL,0x4
  00c7:03af  PUSH AX
  00c7:03b0  MOV AX,0x0
  00c7:03b3  PUSH AX
  00c7:03b4  MOV AX,0xc
  00c7:03b7  PUSH DS
  00c7:03b8  PUSH AX
  00c7:03b9  CALLF 0x01f8:0009
  00c7:03be  TEST byte ptr [BP + 0x4],0x4
  00c7:03c2  JNZ 0x00c7:03c7
  00c7:03c4  JMP 0x00c7:03f3
  00c7:03c7  MOV AX,word ptr [0x10]
  00c7:03cb  MOV word ptr [0xc],AX
  00c7:03cf  MOV word ptr [0xe],0x1
  00c7:03d5  LES BX,[BP + 0x6]
  00c7:03d8  PUSH word ptr ES:[BX]
  00c7:03db  LES BX,[BP + 0x6]
  00c7:03de  PUSH word ptr ES:[BX + 0x6]
  00c7:03e2  MOV AL,0x4
  00c7:03e4  PUSH AX
  00c7:03e5  MOV AX,0x0
  00c7:03e8  PUSH AX
  00c7:03e9  MOV AX,0xc
  00c7:03ec  PUSH DS
  00c7:03ed  PUSH AX
  00c7:03ee  CALLF 0x01f8:0009
  00c7:03f3  POP BP
  00c7:03f4  RET 0x6

FUN_00c7_03f7:
  00c7:03f7  PUSH BP
  00c7:03f8  MOV BP,SP
  00c7:03fa  LES BX,[BP + 0x6]
  00c7:03fd  MOV AX,word ptr ES:[BX + 0x4]
  00c7:0401  LES BX,[BP + 0x6]
  00c7:0404  SUB AX,word ptr ES:[BX]
  00c7:0407  INC AX
  00c7:0408  MOV word ptr [0x16],AX
  00c7:040c  LES BX,[BP + 0x6]
  00c7:040f  MOV AX,word ptr ES:[BX + 0x6]
  00c7:0413  LES BX,[BP + 0x6]
  00c7:0416  SUB AX,word ptr ES:[BX + 0x2]
  00c7:041a  INC AX
  00c7:041b  MOV word ptr [0x18],AX
  00c7:041f  TEST byte ptr [BP + 0x4],0x4
  00c7:0423  JNZ 0x00c7:0428
  00c7:0425  JMP 0x00c7:0431
  00c7:0428  MOV AX,word ptr [0x18]
  00c7:042c  DEC AX
  00c7:042d  MOV word ptr [0x18],AX
  00c7:0431  TEST byte ptr [BP + 0x4],0x8
  00c7:0435  JNZ 0x00c7:043a
  00c7:0437  JMP 0x00c7:0452
  00c7:043a  MOV AX,word ptr [0x18]
  00c7:043e  DEC AX
  00c7:043f  MOV word ptr [0x18],AX
  00c7:0443  LES BX,[BP + 0x6]
  00c7:0446  MOV AX,word ptr ES:[BX + 0x2]
  00c7:044a  INC AX
  00c7:044b  MOV word ptr [0x14],AX
  00c7:044f  JMP 0x00c7:045d
  00c7:0452  LES BX,[BP + 0x6]
  00c7:0455  MOV AX,word ptr ES:[BX + 0x2]
  00c7:0459  MOV word ptr [0x14],AX
  00c7:045d  TEST byte ptr [BP + 0x4],0x8
  00c7:0461  JNZ 0x00c7:0466
  00c7:0463  JMP 0x00c7:049d
  00c7:0466  LES BX,[BP + 0xc]
  00c7:0469  PUSH ES
  00c7:046a  PUSH BX
  00c7:046b  LES BX,[BP + 0x6]
  00c7:046e  PUSH word ptr ES:[BX]
  00c7:0471  LES BX,[BP + 0x6]
  00c7:0474  PUSH word ptr ES:[BX + 0x2]
  00c7:0478  PUSH word ptr [0x16]
  00c7:047c  MOV AX,0x1
  00c7:047f  PUSH AX
  00c7:0480  PUSH word ptr [BP + 0xa]
  00c7:0483  CALLF 0x00cf:0387
  00c7:0488  MOV word ptr [0x1a],AX
  00c7:048c  CMP AX,0xffff
  00c7:0490  JLE 0x00c7:0495
  00c7:0492  JMP 0x00c7:049d
  00c7:0495  MOV AX,word ptr [0x1a]
  00c7:0499  POP BP
  00c7:049a  RET 0xc
  00c7:049d  TEST byte ptr [BP + 0x4],0x2
  00c7:04a1  JNZ 0x00c7:04a6
  00c7:04a3  JMP 0x00c7:04db
  00c7:04a6  LES BX,[BP + 0xc]
  00c7:04a9  PUSH ES
  00c7:04aa  PUSH BX
  00c7:04ab  LES BX,[BP + 0x6]
  00c7:04ae  PUSH word ptr ES:[BX + 0x4]
  00c7:04b2  PUSH word ptr [0x14]
  00c7:04b6  MOV AX,0x1
  00c7:04b9  PUSH AX
  00c7:04ba  PUSH word ptr [0x18]
  00c7:04be  PUSH word ptr [BP + 0xa]
  00c7:04c1  CALLF 0x00cf:0387
  00c7:04c6  MOV word ptr [0x1a],AX
  00c7:04ca  CMP AX,0xffff
  00c7:04ce  JLE 0x00c7:04d3
  00c7:04d0  JMP 0x00c7:04db
  00c7:04d3  MOV AX,word ptr [0x1a]
  00c7:04d7  POP BP
  00c7:04d8  RET 0xc
  00c7:04db  TEST byte ptr [BP + 0x4],0x1
  00c7:04df  JNZ 0x00c7:04e4
  00c7:04e1  JMP 0x00c7:0518
  00c7:04e4  LES BX,[BP + 0xc]
  00c7:04e7  PUSH ES
  00c7:04e8  PUSH BX
  00c7:04e9  LES BX,[BP + 0x6]
  00c7:04ec  PUSH word ptr ES:[BX]
  00c7:04ef  PUSH word ptr [0x14]
  00c7:04f3  MOV AX,0x1
  00c7:04f6  PUSH AX
  00c7:04f7  PUSH word ptr [0x18]
  00c7:04fb  PUSH word ptr [BP + 0xa]
  00c7:04fe  CALLF 0x00cf:0387
  00c7:0503  MOV word ptr [0x1a],AX
  00c7:0507  CMP AX,0xffff
  00c7:050b  JLE 0x00c7:0510
  00c7:050d  JMP 0x00c7:0518
  00c7:0510  MOV AX,word ptr [0x1a]
  00c7:0514  POP BP
  00c7:0515  RET 0xc
  00c7:0518  TEST byte ptr [BP + 0x4],0x4
  00c7:051c  JNZ 0x00c7:0521
  00c7:051e  JMP 0x00c7:0558
  00c7:0521  LES BX,[BP + 0xc]
  00c7:0524  PUSH ES
  00c7:0525  PUSH BX
  00c7:0526  LES BX,[BP + 0x6]
  00c7:0529  PUSH word ptr ES:[BX]
  00c7:052c  LES BX,[BP + 0x6]
  00c7:052f  PUSH word ptr ES:[BX + 0x6]
  00c7:0533  PUSH word ptr [0x16]
  00c7:0537  MOV AX,0x1
  00c7:053a  PUSH AX
  00c7:053b  PUSH word ptr [BP + 0xa]
  00c7:053e  CALLF 0x00cf:0387
  00c7:0543  MOV word ptr [0x1a],AX
  00c7:0547  CMP AX,0xffff
  00c7:054b  JLE 0x00c7:0550
  00c7:054d  JMP 0x00c7:0558
  00c7:0550  MOV AX,word ptr [0x1a]
  00c7:0554  POP BP
  00c7:0555  RET 0xc
  00c7:0558  MOV AX,0x2
  00c7:055b  POP BP
  00c7:055c  RET 0xc

DSHPRM_14_MAY_84_055f:
  00c7:055f  PUSH DS
  00c7:0560  MOV DS,word ptr CS:[0x0]
  00c7:0565  PUSH BP
  00c7:0566  MOV BP,SP
  00c7:0568  LES BX,[BP + 0xa]
  00c7:056b  CMP word ptr ES:[BX],0x2
  00c7:0570  SBB AL,AL
  00c7:0572  LES BX,[BP + 0xa]
  00c7:0575  CMP word ptr ES:[BX + 0x2],0x2
  00c7:057b  SBB CL,CL
  00c7:057d  OR AL,CL
  00c7:057f  RCR AL,0x1
  00c7:0581  JC 0x00c7:0586
  00c7:0583  JMP 0x00c7:058e
  00c7:0586  MOV AX,0x2
  00c7:0589  POP BP
  00c7:058a  POP DS
  00c7:058b  RETF 0x16
  00c7:058e  LES BX,[BP + 0x1a]
  00c7:0591  PUSH ES
  00c7:0592  PUSH BX
  00c7:0593  LES BX,[BP + 0x14]
  00c7:0596  PUSH ES
  00c7:0597  PUSH BX
  00c7:0598  PUSH word ptr [BP + 0x12]
  00c7:059b  PUSH word ptr [BP + 0x10]
  00c7:059e  LES BX,[BP + 0xa]
  00c7:05a1  PUSH word ptr ES:[BX]
  00c7:05a4  LES BX,[BP + 0xa]
  00c7:05a7  PUSH word ptr ES:[BX + 0x2]
  00c7:05ab  MOV AX,0x1c
  00c7:05ae  PUSH DS
  00c7:05af  PUSH AX
  00c7:05b0  CALL 0x00c7:0002
  00c7:05b3  MOV byte ptr [0x61],AL
  00c7:05b7  OR AL,AL
  00c7:05b9  JZ 0x00c7:05be
  00c7:05bb  JMP 0x00c7:05c6
  00c7:05be  MOV AX,0x2
  00c7:05c1  POP BP
  00c7:05c2  POP DS
  00c7:05c3  RETF 0x16
  00c7:05c6  CMP word ptr [BP + 0x18],0xffff
  00c7:05cb  JNZ 0x00c7:05d0
  00c7:05cd  JMP 0x00c7:05fa
  00c7:05d0  LES BX,[BP + 0x1a]
  00c7:05d3  PUSH ES
  00c7:05d4  PUSH BX
  00c7:05d5  PUSH word ptr [BP + 0x18]
  00c7:05d8  MOV AX,0x1c
  00c7:05db  PUSH DS
  00c7:05dc  PUSH AX
  00c7:05dd  PUSH word ptr [0x61]
  00c7:05e1  CALL 0x00c7:03f7
  00c7:05e4  MOV word ptr [0x24],AX
  00c7:05e8  CMP AX,0xffff
  00c7:05ec  JLE 0x00c7:05f1
  00c7:05ee  JMP 0x00c7:05fa
  00c7:05f1  MOV AX,word ptr [0x24]
  00c7:05f5  POP BP
  00c7:05f6  POP DS
  00c7:05f7  RETF 0x16
  00c7:05fa  LES BX,[BP + 0xa]
  00c7:05fd  PUSH word ptr ES:[BX + 0x4]
  00c7:0601  PUSH word ptr [BP + 0xe]
  00c7:0604  PUSH word ptr [0x61]
  00c7:0608  PUSH word ptr [0x1c]
  00c7:060c  PUSH word ptr [0x1e]
  00c7:0610  PUSH word ptr [0x20]
  00c7:0614  PUSH word ptr [0x22]
  00c7:0618  PUSH word ptr [BP + 0x8]
  00c7:061b  CALLF 0x00d5:0000
  00c7:0620  MOV AX,0x2
  00c7:0623  POP BP
  00c7:0624  POP DS
  00c7:0625  RETF 0x16

DSHPRM_14_MAY_84_0628:
  00c7:0628  PUSH DS
  00c7:0629  MOV DS,word ptr CS:[0x0]
  00c7:062e  PUSH BP
  00c7:062f  MOV BP,SP
  00c7:0631  LES BX,[BP + 0x8]
  00c7:0634  CMP word ptr ES:[BX],0x2
  00c7:0639  SBB AL,AL
  00c7:063b  LES BX,[BP + 0x8]
  00c7:063e  CMP word ptr ES:[BX + 0x2],0x2
  00c7:0644  SBB CL,CL
  00c7:0646  OR AL,CL
  00c7:0648  RCR AL,0x1
  00c7:064a  JC 0x00c7:064f
  00c7:064c  JMP 0x00c7:0654
  00c7:064f  POP BP
  00c7:0650  POP DS
  00c7:0651  RETF 0x10
  00c7:0654  LES BX,[BP + 0x14]
  00c7:0657  PUSH ES
  00c7:0658  PUSH BX
  00c7:0659  LES BX,[BP + 0x10]
  00c7:065c  PUSH ES
  00c7:065d  PUSH BX
  00c7:065e  PUSH word ptr [BP + 0xe]
  00c7:0661  PUSH word ptr [BP + 0xc]
  00c7:0664  LES BX,[BP + 0x8]
  00c7:0667  PUSH word ptr ES:[BX]
  00c7:066a  LES BX,[BP + 0x8]
  00c7:066d  PUSH word ptr ES:[BX + 0x2]
  00c7:0671  MOV AX,0x26
  00c7:0674  PUSH DS
  00c7:0675  PUSH AX
  00c7:0676  CALL 0x00c7:0002
  00c7:0679  MOV byte ptr [0x62],AL
  00c7:067d  OR AL,AL
  00c7:067f  JZ 0x00c7:0684
  00c7:0681  JMP 0x00c7:0689
  00c7:0684  POP BP
  00c7:0685  POP DS
  00c7:0686  RETF 0x10
  00c7:0689  MOV AX,0x26
  00c7:068c  PUSH DS
  00c7:068d  PUSH AX
  00c7:068e  PUSH word ptr [0x62]
  00c7:0692  CALL 0x00c7:02be
  00c7:0695  POP BP
  00c7:0696  POP DS
  00c7:0697  RETF 0x10

FUN_00c7_069a:
  00c7:069a  PUSH BP
  00c7:069b  MOV BP,SP
  00c7:069d  LES BX,[BP + 0x1c]
  00c7:06a0  MOV AX,word ptr ES:[BX]
  00c7:06a3  LES BX,[BP + 0x20]
  00c7:06a6  CMP AX,word ptr ES:[BX + 0x4]
  00c7:06aa  MOV AL,0xff
  00c7:06ac  JNC 0x00c7:06af
  00c7:06ae  INC AX
  00c7:06af  LES BX,[BP + 0x14]
  00c7:06b2  MOV CX,word ptr ES:[BX + 0x1]
  00c7:06b6  LES BX,[BP + 0x1c]
  00c7:06b9  ADD CX,word ptr ES:[BX]
  00c7:06bc  DEC CX
  00c7:06bd  LES BX,[BP + 0x20]
  00c7:06c0  CMP CX,word ptr ES:[BX]
  00c7:06c3  SBB CL,CL
  00c7:06c5  OR AL,CL
  00c7:06c7  LES BX,[BP + 0x18]
  00c7:06ca  MOV CX,word ptr ES:[BX]
  00c7:06cd  LES BX,[BP + 0x20]
  00c7:06d0  CMP CX,word ptr ES:[BX + 0x6]
  00c7:06d4  MOV CL,0xff
  00c7:06d6  JNC 0x00c7:06d9
  00c7:06d8  INC CX
  00c7:06d9  OR AL,CL
  00c7:06db  LES BX,[BP + 0x14]
  00c7:06de  MOV CX,word ptr ES:[BX + 0x3]
  00c7:06e2  LES BX,[BP + 0x18]
  00c7:06e5  ADD CX,word ptr ES:[BX]
  00c7:06e8  DEC CX
  00c7:06e9  LES BX,[BP + 0x20]
  00c7:06ec  CMP CX,word ptr ES:[BX + 0x2]
  00c7:06f0  SBB CL,CL
  00c7:06f2  OR AL,CL
  00c7:06f4  RCR AL,0x1
  00c7:06f6  JC 0x00c7:06fb
  00c7:06f8  JMP 0x00c7:0702
  00c7:06fb  MOV AX,0xffff
  00c7:06fe  POP BP
  00c7:06ff  RET 0x24
  00c7:0702  MOV AX,0x0
  00c7:0705  LES BX,[BP + 0x4]
  00c7:0708  MOV word ptr ES:[BX],AX
  00c7:070b  LES BX,[BP + 0x8]
  00c7:070e  MOV word ptr ES:[BX],AX
  00c7:0711  LES BX,[BP + 0xc]
  00c7:0714  MOV word ptr ES:[BX],AX
  00c7:0717  LES BX,[BP + 0x10]
  00c7:071a  MOV word ptr ES:[BX],AX
  00c7:071d  LES BX,[BP + 0x1c]
  00c7:0720  MOV AX,word ptr ES:[BX]
  00c7:0723  LES BX,[BP + 0x20]
  00c7:0726  CMP AX,word ptr ES:[BX]
  00c7:0729  JC 0x00c7:072e
  00c7:072b  JMP 0x00c7:074c
  00c7:072e  LES BX,[BP + 0x20]
  00c7:0731  MOV AX,word ptr ES:[BX]
  00c7:0734  LES BX,[BP + 0x1c]
  00c7:0737  SUB AX,word ptr ES:[BX]
  00c7:073a  LES BX,[BP + 0x10]
  00c7:073d  MOV word ptr ES:[BX],AX
  00c7:0740  LES BX,[BP + 0x20]
  00c7:0743  MOV AX,word ptr ES:[BX]
  00c7:0746  LES BX,[BP + 0x1c]
  00c7:0749  MOV word ptr ES:[BX],AX
  00c7:074c  LES BX,[BP + 0x14]
  00c7:074f  MOV AX,word ptr ES:[BX + 0x1]
  00c7:0753  LES BX,[BP + 0x10]
  00c7:0756  SUB AX,word ptr ES:[BX]
  00c7:0759  DEC AX
  00c7:075a  LES BX,[BP + 0x1c]
  00c7:075d  ADD AX,word ptr ES:[BX]
  00c7:0760  LES BX,[BP + 0x20]
  00c7:0763  CMP AX,word ptr ES:[BX + 0x4]
  00c7:0767  JNC 0x00c7:076c
  00c7:0769  JMP 0x00c7:078c
  00c7:076c  LES BX,[BP + 0x14]
  00c7:076f  MOV AX,word ptr ES:[BX + 0x1]
  00c7:0773  LES BX,[BP + 0x1c]
  00c7:0776  ADD AX,word ptr ES:[BX]
  00c7:0779  LES BX,[BP + 0x10]
  00c7:077c  SUB AX,word ptr ES:[BX]
  00c7:077f  LES BX,[BP + 0x20]
  00c7:0782  SUB AX,word ptr ES:[BX + 0x4]
  00c7:0786  LES BX,[BP + 0xc]
  00c7:0789  MOV word ptr ES:[BX],AX
  00c7:078c  LES BX,[BP + 0x18]
  00c7:078f  MOV AX,word ptr ES:[BX]
  00c7:0792  LES BX,[BP + 0x20]
  00c7:0795  CMP AX,word ptr ES:[BX + 0x2]
  00c7:0799  JC 0x00c7:079e
  00c7:079b  JMP 0x00c7:07be
  00c7:079e  LES BX,[BP + 0x20]
  00c7:07a1  MOV AX,word ptr ES:[BX + 0x2]
  00c7:07a5  LES BX,[BP + 0x18]
  00c7:07a8  SUB AX,word ptr ES:[BX]
  00c7:07ab  LES BX,[BP + 0x4]
  00c7:07ae  MOV word ptr ES:[BX],AX
  00c7:07b1  LES BX,[BP + 0x20]
  00c7:07b4  MOV AX,word ptr ES:[BX + 0x2]
  00c7:07b8  LES BX,[BP + 0x18]
  00c7:07bb  MOV word ptr ES:[BX],AX
  00c7:07be  LES BX,[BP + 0x14]
  00c7:07c1  MOV AX,word ptr ES:[BX + 0x3]
  00c7:07c5  LES BX,[BP + 0x4]
  00c7:07c8  SUB AX,word ptr ES:[BX]
  00c7:07cb  DEC AX
  00c7:07cc  LES BX,[BP + 0x18]
  00c7:07cf  ADD AX,word ptr ES:[BX]
  00c7:07d2  LES BX,[BP + 0x20]
  00c7:07d5  CMP AX,word ptr ES:[BX + 0x6]
  00c7:07d9  JNC 0x00c7:07de
  00c7:07db  JMP 0x00c7:07fe
  00c7:07de  LES BX,[BP + 0x14]
  00c7:07e1  MOV AX,word ptr ES:[BX + 0x3]
  00c7:07e5  LES BX,[BP + 0x18]
  00c7:07e8  ADD AX,word ptr ES:[BX]
  00c7:07eb  LES BX,[BP + 0x4]
  00c7:07ee  SUB AX,word ptr ES:[BX]
  00c7:07f1  LES BX,[BP + 0x20]
  00c7:07f4  SUB AX,word ptr ES:[BX + 0x6]
  00c7:07f8  LES BX,[BP + 0x8]
  00c7:07fb  MOV word ptr ES:[BX],AX
  00c7:07fe  MOV AX,0x2
  00c7:0801  POP BP
  00c7:0802  RET 0x24

FUN_00c7_0805:
  00c7:0805  PUSH BP
  00c7:0806  MOV BP,SP
  00c7:0808  LES BX,[BP + 0xc]
  00c7:080b  MOV AX,word ptr ES:[BX + 0x1]
  00c7:080f  MOV word ptr [0x36],AX
  00c7:0813  LES BX,[BP + 0xc]
  00c7:0816  MOV AX,word ptr ES:[BX + 0x3]
  00c7:081a  MOV word ptr [0x38],AX
  00c7:081e  MOV AX,word ptr [BP + 0xa]
  00c7:0821  ADD AX,word ptr [BP + 0x8]
  00c7:0824  CMP AX,word ptr [0x36]
  00c7:0828  JC 0x00c7:082d
  00c7:082a  JMP 0x00c7:083e
  00c7:082d  MOV AX,word ptr [0x36]
  00c7:0831  SUB AX,word ptr [BP + 0xa]
  00c7:0834  SUB AX,word ptr [BP + 0x8]
  00c7:0837  MOV word ptr [0x32],AX
  00c7:083b  JMP 0x00c7:0847
  00c7:083e  MOV BX,0x0
  00c7:0841  MOV BX,ES
  00c7:0843  POP BP
  00c7:0844  RET 0xc
  00c7:0847  MOV AX,word ptr [BP + 0x6]
  00c7:084a  ADD AX,word ptr [BP + 0x4]
  00c7:084d  CMP AX,word ptr [0x38]
  00c7:0851  JC 0x00c7:0856
  00c7:0853  JMP 0x00c7:0867
  00c7:0856  MOV AX,word ptr [0x38]
  00c7:085a  SUB AX,word ptr [BP + 0x6]
  00c7:085d  SUB AX,word ptr [BP + 0x4]
  00c7:0860  MOV word ptr [0x34],AX
  00c7:0864  JMP 0x00c7:0870
  00c7:0867  MOV BX,0x0
  00c7:086a  MOV BX,ES
  00c7:086c  POP BP
  00c7:086d  RET 0xc
  00c7:0870  MOV AX,0x2e
  00c7:0873  PUSH DS
  00c7:0874  PUSH AX
  00c7:0875  MOV AX,word ptr [0x32]
  00c7:0879  SHL AX,0x1
  00c7:087b  MUL word ptr [0x34]
  00c7:087f  ADD AX,0x5
  00c7:0883  MOV DX,0x0
  00c7:0886  PUSH DX
  00c7:0887  PUSH AX
  00c7:0888  MOV AX,0x0
  00c7:088b  PUSH AX
  00c7:088c  CALLF 0x01fa:0087
  00c7:0891  CMP AX,0xffff
  00c7:0895  JLE 0x00c7:089a
  00c7:0897  JMP 0x00c7:08a3
  00c7:089a  MOV BX,0x0
  00c7:089d  MOV BX,ES
  00c7:089f  POP BP
  00c7:08a0  RET 0xc
  00c7:08a3  LES BX,[BP + 0xc]
  00c7:08a6  MOV AL,byte ptr ES:[BX]
  00c7:08a9  LES BX,[0x2e]
  00c7:08ad  MOV byte ptr ES:[BX],AL
  00c7:08b0  MOV AX,word ptr [0x32]
  00c7:08b4  LES BX,[0x2e]
  00c7:08b8  MOV word ptr ES:[BX + 0x1],AX
  00c7:08bc  MOV AX,word ptr [0x34]
  00c7:08c0  LES BX,[0x2e]
  00c7:08c4  MOV word ptr ES:[BX + 0x3],AX
  00c7:08c8  LES BX,[BP + 0xc]
  00c7:08cb  PUSH ES
  00c7:08cc  PUSH BX
  00c7:08cd  MOV AX,word ptr [BP + 0x4]
  00c7:08d0  MUL word ptr [0x36]
  00c7:08d4  SHL AX,0x1
  00c7:08d6  ADD AX,0x5
  00c7:08da  PUSH AX
  00c7:08db  CALLF 0x01e2:0002
  00c7:08e0  MOV word ptr [BP + 0xc],BX
  00c7:08e3  MOV word ptr [BP + 0xe],ES
  00c7:08e6  LES BX,[0x2e]
  00c7:08ea  PUSH ES
  00c7:08eb  PUSH BX
  00c7:08ec  MOV AX,0x5
  00c7:08ef  PUSH AX
  00c7:08f0  CALLF 0x01e2:0002
  00c7:08f5  MOV word ptr [0x3a],BX
  00c7:08f9  MOV word ptr [0x3c],ES
  00c7:08fd  MOV word ptr [0x3e],0x0
  00c7:0903  MOV AX,word ptr [0x38]
  00c7:0907  SUB AX,word ptr [BP + 0x4]
  00c7:090a  SUB AX,word ptr [BP + 0x6]
  00c7:090d  DEC AX
  00c7:090e  CMP AX,word ptr [0x3e]
  00c7:0912  JNC 0x00c7:0917
  00c7:0914  JMP 0x00c7:097a
  00c7:0917  LES BX,[BP + 0xc]
  00c7:091a  PUSH ES
  00c7:091b  PUSH BX
  00c7:091c  MOV AX,word ptr [BP + 0xa]
  00c7:091f  SHL AX,0x1
  00c7:0921  PUSH AX
  00c7:0922  CALLF 0x01e2:0002
  00c7:0927  MOV SI,BX
  00c7:0929  PUSH ES
  00c7:092a  LES DI,[0x3a]
  00c7:092e  MOV CX,word ptr [0x32]
  00c7:0932  PUSH DS
  00c7:0933  MOV DS,word ptr [BP + -0x2]
  00c7:0936  CLD
  00c7:0937  MOVSW.REP ES:DI,SI
  00c7:0939  POP DS
  00c7:093a  POP CX
  00c7:093b  LES BX,[0x3a]
  00c7:093f  PUSH ES
  00c7:0940  PUSH BX
  00c7:0941  MOV AX,word ptr [0x32]
  00c7:0945  SHL AX,0x1
  00c7:0947  PUSH AX
  00c7:0948  CALLF 0x01e2:0002
  00c7:094d  MOV word ptr [0x3a],BX
  00c7:0951  MOV word ptr [0x3c],ES
  00c7:0955  LES BX,[BP + 0xc]
  00c7:0958  PUSH ES
  00c7:0959  PUSH BX
  00c7:095a  MOV AX,word ptr [0x36]
  00c7:095e  SHL AX,0x1
  00c7:0960  PUSH AX
  00c7:0961  CALLF 0x01e2:0002
  00c7:0966  MOV word ptr [BP + 0xc],BX
  00c7:0969  MOV word ptr [BP + 0xe],ES
  00c7:096c  MOV AX,word ptr [0x3e]
  00c7:0970  INC AX
  00c7:0971  MOV word ptr [0x3e],AX
  00c7:0975  JZ 0x00c7:097a
  00c7:0977  JMP 0x00c7:0903
  00c7:097a  LES BX,[0x2e]
  00c7:097e  POP BP
  00c7:097f  RET 0xc

FUN_00c7_0982:
  00c7:0982  PUSH BP
  00c7:0983  MOV BP,SP
  00c7:0985  MOV AX,0x0
  00c7:0988  MOV DX,AX
  00c7:098a  LES BX,[BP + 0x8]
  00c7:098d  MOV word ptr ES:[BX],AX
  00c7:0990  MOV word ptr ES:[BX + 0x2],DX
  00c7:0994  LES BX,[BP + 0xc]
  00c7:0997  CMP word ptr ES:[BX + 0x1],0x0
  00c7:099c  MOV AL,0xff
  00c7:099e  JZ 0x00c7:09a1
  00c7:09a0  INC AX
  00c7:09a1  LES BX,[BP + 0xc]
  00c7:09a4  CMP word ptr ES:[BX + 0x3],0x0
  00c7:09a9  MOV CL,0xff
  00c7:09ab  JZ 0x00c7:09ae
  00c7:09ad  INC CX
  00c7:09ae  OR AL,CL
  00c7:09b0  RCR AL,0x1
  00c7:09b2  JC 0x00c7:09b7
  00c7:09b4  JMP 0x00c7:09be
  00c7:09b7  MOV AX,0xffff
  00c7:09ba  POP BP
  00c7:09bb  RET 0x10
  00c7:09be  LES BX,[BP + 0x10]
  00c7:09c1  CMP word ptr ES:[BX + 0x18],0x1
  00c7:09c7  JNZ 0x00c7:09cc
  00c7:09c9  JMP 0x00c7:0a68
  00c7:09cc  LES BX,[BP + 0xc]
  00c7:09cf  CMP byte ptr ES:[BX],0x1
  00c7:09d3  MOV AL,0xff
  00c7:09d5  JZ 0x00c7:09d8
  00c7:09d7  INC AX
  00c7:09d8  LES BX,[BP + 0xc]
  00c7:09db  CMP byte ptr ES:[BX],0x2
  00c7:09df  MOV CL,0xff
  00c7:09e1  JZ 0x00c7:09e4
  00c7:09e3  INC CX
  00c7:09e4  OR AL,CL
  00c7:09e6  RCR AL,0x1
  00c7:09e8  JC 0x00c7:09ed
  00c7:09ea  JMP 0x00c7:09f4
  00c7:09ed  MOV AX,0xffff
  00c7:09f0  POP BP
  00c7:09f1  RET 0x10
  00c7:09f4  LES BX,[BP + 0xc]
  00c7:09f7  CMP word ptr ES:[BX + 0x1],0x1
  00c7:09fd  MOV AL,0xff
  00c7:09ff  JNZ 0x00c7:0a02
  00c7:0a01  INC AX
  00c7:0a02  LES BX,[BP + 0xc]
  00c7:0a05  CMP word ptr ES:[BX + 0x3],0x1
  00c7:0a0b  MOV CL,0xff
  00c7:0a0d  JNZ 0x00c7:0a10
  00c7:0a0f  INC CX
  00c7:0a10  OR AL,CL
  00c7:0a12  RCR AL,0x1
  00c7:0a14  JC 0x00c7:0a19
  00c7:0a16  JMP 0x00c7:0a68
  00c7:0a19  LES BX,[BP + 0xc]
  00c7:0a1c  MOV AX,word ptr ES:[BX + 0x1]
  00c7:0a20  MOV word ptr [0x63],AX
  00c7:0a24  LES BX,[BP + 0xc]
  00c7:0a27  MOV AX,word ptr ES:[BX + 0x3]
  00c7:0a2b  MOV word ptr [0x65],AX
  00c7:0a2f  LES BX,[BP + 0x10]
  00c7:0a32  MOV AL,byte ptr ES:[BX + 0x8d]
  00c7:0a37  NOT AL
  00c7:0a39  RCR AL,0x1
  00c7:0a3b  JC 0x00c7:0a40
  00c7:0a3d  JMP 0x00c7:0a4f
  00c7:0a40  LES BX,[BP + 0x4]
  00c7:0a43  MOV byte ptr ES:[BX],0x4
  00c7:0a47  MOV byte ptr [0x67],0x10
  00c7:0a4c  JMP 0x00c7:0a5b
  00c7:0a4f  LES BX,[BP + 0x4]
  00c7:0a52  MOV byte ptr ES:[BX],0x3
  00c7:0a56  MOV byte ptr [0x67],0x0
  00c7:0a5b  MOV AX,0x63
  00c7:0a5e  LES BX,[BP + 0x8]
  00c7:0a61  MOV word ptr ES:[BX],AX
  00c7:0a64  MOV word ptr ES:[BX + 0x2],DS
  00c7:0a68  MOV AX,0x2
  00c7:0a6b  POP BP
  00c7:0a6c  RET 0x10

DSHPRM_14_MAY_84_0a6f:
  00c7:0a6f  PUSH DS
  00c7:0a70  MOV DS,word ptr CS:[0x0]
  00c7:0a75  PUSH BP
  00c7:0a76  MOV BP,SP
  00c7:0a78  LES BX,[BP + 0x18]
  00c7:0a7b  PUSH ES
  00c7:0a7c  PUSH BX
  00c7:0a7d  LES BX,[BP + 0x8]
  00c7:0a80  PUSH ES
  00c7:0a81  PUSH BX
  00c7:0a82  MOV AX,0x40
  00c7:0a85  PUSH DS
  00c7:0a86  PUSH AX
  00c7:0a87  MOV AX,0x68
  00c7:0a8a  PUSH DS
  00c7:0a8b  PUSH AX
  00c7:0a8c  CALL 0x00c7:0982
  00c7:0a8f  CMP AX,0xffff
  00c7:0a93  JLE 0x00c7:0a98
  00c7:0a95  JMP 0x00c7:0aa0
  00c7:0a98  MOV AX,0x2
  00c7:0a9b  POP BP
  00c7:0a9c  POP DS
  00c7:0a9d  RETF 0x14
  00c7:0aa0  MOV AX,word ptr [0x42]
  00c7:0aa4  OR AX,word ptr [0x40]
  00c7:0aa8  JNZ 0x00c7:0aad
  00c7:0aaa  JMP 0x00c7:0ad7
  00c7:0aad  LES BX,[BP + 0x18]
  00c7:0ab0  PUSH ES
  00c7:0ab1  PUSH BX
  00c7:0ab2  PUSH word ptr [BP + 0x16]
  00c7:0ab5  LES BX,[BP + 0x12]
  00c7:0ab8  PUSH ES
  00c7:0ab9  PUSH BX
  00c7:0aba  PUSH word ptr [BP + 0x10]
  00c7:0abd  PUSH word ptr [BP + 0xe]
  00c7:0ac0  PUSH word ptr [BP + 0xc]
  00c7:0ac3  LES BX,[0x40]
  00c7:0ac7  PUSH ES
  00c7:0ac8  PUSH BX
  00c7:0ac9  PUSH word ptr [0x68]
  00c7:0acd  CALLF 0x00c7:055f
  00c7:0ad2  POP BP
  00c7:0ad3  POP DS
  00c7:0ad4  RETF 0x14
  00c7:0ad7  LES BX,[BP + 0x18]
  00c7:0ada  CMP word ptr ES:[BX + 0x18],0x1
  00c7:0ae0  JNZ 0x00c7:0ae5
  00c7:0ae2  JMP 0x00c7:0b16
  00c7:0ae5  MOV AX,word ptr [BP + 0x10]
  00c7:0ae8  LES BX,[BP + 0x18]
  00c7:0aeb  XOR DX,DX
  00c7:0aed  DIV word ptr ES:[BX + 0x18]
  00c7:0af1  LES BX,[BP + 0x18]
  00c7:0af4  MUL word ptr ES:[BX + 0x18]
  00c7:0af8  MOV word ptr [0x44],AX
  00c7:0afc  MOV AX,word ptr [BP + 0xe]
  00c7:0aff  LES BX,[BP + 0x18]
  00c7:0b02  XOR DX,DX
  00c7:0b04  DIV word ptr ES:[BX + 0x18]
  00c7:0b08  LES BX,[BP + 0x18]
  00c7:0b0b  MUL word ptr ES:[BX + 0x18]
  00c7:0b0f  MOV word ptr [0x46],AX
  00c7:0b13  JMP 0x00c7:0b24
  00c7:0b16  MOV AX,word ptr [BP + 0x10]
  00c7:0b19  MOV word ptr [0x44],AX
  00c7:0b1d  MOV AX,word ptr [BP + 0xe]
  00c7:0b20  MOV word ptr [0x46],AX
  00c7:0b24  LES BX,[BP + 0x18]
  00c7:0b27  PUSH ES
  00c7:0b28  PUSH BX
  00c7:0b29  LES BX,[BP + 0x12]
  00c7:0b2c  PUSH ES
  00c7:0b2d  PUSH BX
  00c7:0b2e  MOV AX,0x44
  00c7:0b31  PUSH DS
  00c7:0b32  PUSH AX
  00c7:0b33  MOV AX,0x46
  00c7:0b36  PUSH DS
  00c7:0b37  PUSH AX
  00c7:0b38  LES BX,[BP + 0x8]
  00c7:0b3b  PUSH ES
  00c7:0b3c  PUSH BX
  00c7:0b3d  MOV AX,0x48
  00c7:0b40  PUSH DS
  00c7:0b41  PUSH AX
  00c7:0b42  MOV AX,0x4a
  00c7:0b45  PUSH DS
  00c7:0b46  PUSH AX
  00c7:0b47  MOV AX,0x4c
  00c7:0b4a  PUSH DS
  00c7:0b4b  PUSH AX
  00c7:0b4c  MOV AX,0x4e
  00c7:0b4f  PUSH DS
  00c7:0b50  PUSH AX
  00c7:0b51  CALL 0x00c7:069a
  00c7:0b54  CMP AX,0xffff
  00c7:0b58  JLE 0x00c7:0b5d
  00c7:0b5a  JMP 0x00c7:0b65
  00c7:0b5d  MOV AX,0x2
  00c7:0b60  POP BP
  00c7:0b61  POP DS
  00c7:0b62  RETF 0x14
  00c7:0b65  CMP word ptr [0x48],0x0
  00c7:0b6a  MOV AL,0xff
  00c7:0b6c  JNZ 0x00c7:0b6f
  00c7:0b6e  INC AX
  00c7:0b6f  CMP word ptr [0x4a],0x0
  00c7:0b74  MOV CL,0xff
  00c7:0b76  JNZ 0x00c7:0b79
  00c7:0b78  INC CX
  00c7:0b79  OR AL,CL
  00c7:0b7b  CMP word ptr [0x4e],0x0
  00c7:0b80  MOV CL,0xff
  00c7:0b82  JNZ 0x00c7:0b85
  00c7:0b84  INC CX
  00c7:0b85  OR AL,CL
  00c7:0b87  RCR AL,0x1
  00c7:0b89  JC 0x00c7:0b8e
  00c7:0b8b  JMP 0x00c7:0bc2
  00c7:0b8e  LES BX,[BP + 0x8]
  00c7:0b91  PUSH ES
  00c7:0b92  PUSH BX
  00c7:0b93  PUSH word ptr [0x48]
  00c7:0b97  PUSH word ptr [0x4a]
  00c7:0b9b  PUSH word ptr [0x4c]
  00c7:0b9f  PUSH word ptr [0x4e]
  00c7:0ba3  CALL 0x00c7:0805
  00c7:0ba6  MOV word ptr [0x40],BX
  00c7:0baa  MOV word ptr [0x42],ES
  00c7:0bae  MOV AX,ES
  00c7:0bb0  OR AX,BX
  00c7:0bb2  JZ 0x00c7:0bb7
  00c7:0bb4  JMP 0x00c7:0bbf
  00c7:0bb7  MOV AX,0x2
  00c7:0bba  POP BP
  00c7:0bbb  POP DS
  00c7:0bbc  RETF 0x14
  00c7:0bbf  JMP 0x00c7:0bea
  00c7:0bc2  LES BX,[BP + 0x8]
  00c7:0bc5  MOV AX,word ptr ES:[BX + 0x3]
  00c7:0bc9  MOV word ptr [0x50],AX
  00c7:0bcd  LES BX,[BP + 0x8]
  00c7:0bd0  MOV AX,word ptr ES:[BX + 0x3]
  00c7:0bd4  SUB AX,word ptr [0x4c]
  00c7:0bd8  LES BX,[BP + 0x8]
  00c7:0bdb  MOV word ptr ES:[BX + 0x3],AX
  00c7:0bdf  LES AX,[BP + 0x8]
  00c7:0be2  MOV word ptr [0x40],AX
  00c7:0be6  MOV word ptr [0x42],ES
  00c7:0bea  MOV AX,word ptr [0x44]
  00c7:0bee  LES BX,[BP + 0x18]
  00c7:0bf1  SUB AX,word ptr ES:[BX + 0x22]
  00c7:0bf5  LES BX,[BP + 0x18]
  00c7:0bf8  XOR DX,DX
  00c7:0bfa  DIV word ptr ES:[BX + 0x18]
  00c7:0bfe  LES BX,[BP + 0x18]
  00c7:0c01  ADD AX,word ptr ES:[BX + 0x2a]
  00c7:0c05  MOV word ptr [0x44],AX
  00c7:0c09  MOV AX,word ptr [0x46]
  00c7:0c0d  LES BX,[BP + 0x18]
  00c7:0c10  SUB AX,word ptr ES:[BX + 0x24]
  00c7:0c14  LES BX,[BP + 0x18]
  00c7:0c17  XOR DX,DX
  00c7:0c19  DIV word ptr ES:[BX + 0x18]
  00c7:0c1d  LES BX,[BP + 0x18]
  00c7:0c20  ADD AX,word ptr ES:[BX + 0x2c]
  00c7:0c24  MOV word ptr [0x46],AX
  00c7:0c28  CMP word ptr [BP + 0x16],0xffff
  00c7:0c2d  JNZ 0x00c7:0c32
  00c7:0c2f  JMP 0x00c7:0c6d
  00c7:0c32  LES BX,[BP + 0x18]
  00c7:0c35  PUSH ES
  00c7:0c36  PUSH BX
  00c7:0c37  PUSH word ptr [0x44]
  00c7:0c3b  PUSH word ptr [0x46]
  00c7:0c3f  LES BX,[0x40]
  00c7:0c43  PUSH word ptr ES:[BX + 0x1]
  00c7:0c47  LES BX,[0x40]
  00c7:0c4b  PUSH word ptr ES:[BX + 0x3]
  00c7:0c4f  PUSH word ptr [BP + 0x16]
  00c7:0c52  CALLF 0x00cf:0387
  00c7:0c57  MOV word ptr [0x52],AX
  00c7:0c5b  CMP AX,0xffff
  00c7:0c5f  JLE 0x00c7:0c64
  00c7:0c61  JMP 0x00c7:0c6d
  00c7:0c64  MOV AX,word ptr [0x52]
  00c7:0c68  POP BP
  00c7:0c69  POP DS
  00c7:0c6a  RETF 0x14
  00c7:0c6d  PUSH word ptr [0x44]
  00c7:0c71  PUSH word ptr [0x46]
  00c7:0c75  PUSH word ptr [BP + 0xc]
  00c7:0c78  LES BX,[0x40]
  00c7:0c7c  PUSH ES
  00c7:0c7d  PUSH BX
  00c7:0c7e  CALLF 0x01f8:0000
  00c7:0c83  LES AX,[BP + 0x8]
  00c7:0c86  PUSH ES
  00c7:0c87  LES DX,[0x40]
  00c7:0c8b  MOV DI,ES
  00c7:0c8d  POP SI
  00c7:0c8e  MOV CL,0x4
  00c7:0c90  MOV BX,AX
  00c7:0c92  SHR BX,CL
  00c7:0c94  ADD SI,BX
  00c7:0c96  MOV BX,DX
  00c7:0c98  SHR BX,CL
  00c7:0c9a  ADD DI,BX
  00c7:0c9c  CMP SI,DI
  00c7:0c9e  JNZ 0x00c7:0ca7
  00c7:0ca0  AND AL,0xf
  00c7:0ca2  AND DL,0xf
  00c7:0ca5  CMP AL,DL
  00c7:0ca7  JNZ 0x00c7:0cac
  00c7:0ca9  JMP 0x00c7:0ccb
  00c7:0cac  LES BX,[0x40]
  00c7:0cb0  PUSH ES
  00c7:0cb1  PUSH BX
  00c7:0cb2  CALLF 0x01fa:0090
  00c7:0cb7  CMP AX,0xffff
  00c7:0cbb  JLE 0x00c7:0cc0
  00c7:0cbd  JMP 0x00c7:0cc8
  00c7:0cc0  MOV AX,0xfef6
  00c7:0cc3  POP BP
  00c7:0cc4  POP DS
  00c7:0cc5  RETF 0x14
  00c7:0cc8  JMP 0x00c7:0cd6
  00c7:0ccb  MOV AX,word ptr [0x50]
  00c7:0ccf  LES BX,[BP + 0x8]
  00c7:0cd2  MOV word ptr ES:[BX + 0x3],AX
  00c7:0cd6  MOV AX,0x2
  00c7:0cd9  POP BP
  00c7:0cda  POP DS
  00c7:0cdb  RETF 0x14

DSHPRM_14_MAY_84_0cde:
  00c7:0cde  PUSH DS
  00c7:0cdf  MOV DS,word ptr CS:[0x0]
  00c7:0ce4  PUSH BP
  00c7:0ce5  MOV BP,SP
  00c7:0ce7  LES BX,[BP + 0x14]
  00c7:0cea  PUSH ES
  00c7:0ceb  PUSH BX
  00c7:0cec  LES BX,[BP + 0x8]
  00c7:0cef  PUSH ES
  00c7:0cf0  PUSH BX
  00c7:0cf1  MOV AX,0x5c
  00c7:0cf4  PUSH DS
  00c7:0cf5  PUSH AX
  00c7:0cf6  MOV AX,0x69
  00c7:0cf9  PUSH DS
  00c7:0cfa  PUSH AX
  00c7:0cfb  CALL 0x00c7:0982
  00c7:0cfe  CMP AX,0xffff
  00c7:0d02  JLE 0x00c7:0d07
  00c7:0d04  JMP 0x00c7:0d0c
  00c7:0d07  POP BP
  00c7:0d08  POP DS
  00c7:0d09  RETF 0x10
  00c7:0d0c  MOV AX,word ptr [0x5e]
  00c7:0d10  OR AX,word ptr [0x5c]
  00c7:0d14  JNZ 0x00c7:0d19
  00c7:0d16  JMP 0x00c7:0d37
  00c7:0d19  LES BX,[BP + 0x14]
  00c7:0d1c  PUSH ES
  00c7:0d1d  PUSH BX
  00c7:0d1e  LES BX,[BP + 0x10]
  00c7:0d21  PUSH ES
  00c7:0d22  PUSH BX
  00c7:0d23  PUSH word ptr [BP + 0xe]
  00c7:0d26  PUSH word ptr [BP + 0xc]
  00c7:0d29  LES BX,[0x5c]
  00c7:0d2d  PUSH ES
  00c7:0d2e  PUSH BX
  00c7:0d2f  CALLF 0x00c7:0628
  00c7:0d34  JMP 0x00c7:0d7c
  00c7:0d37  MOV AX,word ptr [BP + 0xe]
  00c7:0d3a  MOV word ptr [0x54],AX
  00c7:0d3e  MOV AX,word ptr [BP + 0xc]
  00c7:0d41  MOV word ptr [0x56],AX
  00c7:0d45  MOV AX,word ptr [BP + 0xe]
  00c7:0d48  LES BX,[BP + 0x8]
  00c7:0d4b  ADD AX,word ptr ES:[BX + 0x1]
  00c7:0d4f  MOV word ptr [0x58],AX
  00c7:0d53  MOV AX,word ptr [BP + 0xc]
  00c7:0d56  LES BX,[BP + 0x8]
  00c7:0d59  ADD AX,word ptr ES:[BX + 0x3]
  00c7:0d5d  MOV word ptr [0x5a],AX
  00c7:0d61  LES BX,[BP + 0x14]
  00c7:0d64  PUSH ES
  00c7:0d65  PUSH BX
  00c7:0d66  LES BX,[BP + 0x14]
  00c7:0d69  LEA AX,[BX + 0x22]
  00c7:0d6c  PUSH ES
  00c7:0d6d  PUSH AX
  00c7:0d6e  MOV AX,0x54
  00c7:0d71  PUSH DS
  00c7:0d72  PUSH AX
  00c7:0d73  MOV AX,0x1
  00c7:0d76  PUSH AX
  00c7:0d77  CALLF 0x00c5:0144
  00c7:0d7c  POP BP
  00c7:0d7d  POP DS
  00c7:0d7e  RETF 0x10
