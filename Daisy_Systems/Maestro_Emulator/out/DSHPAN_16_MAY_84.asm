
caseD_de:
  00c9:0002  PUSH BP
  00c9:0003  MOV BP,SP
  00c9:0005  LES BX,[0x8]
  00c9:0009  MOV AX,word ptr ES:[BX]
  00c9:000c  MOV [0xc],AX
  00c9:000f  LES SI,[0x0]
  00c9:0013  MOV AX,word ptr ES:[SI + 0x26]
  00c9:0017  SUB AX,word ptr ES:[SI + 0x22]
  00c9:001b  XOR DX,DX
  00c9:001d  DIV word ptr ES:[SI + 0x18]
  00c9:0021  MOV [0x10],AX
  00c9:0024  LES BX,[0x8]
  00c9:0028  MOV CX,word ptr ES:[BX + 0x4]
  00c9:002c  CMP AX,CX
  00c9:002e  JBE 0x00c9:0034
  00c9:0030  MOV word ptr [0x10],CX
  00c9:0034  LES BX,[0x4]
  00c9:0038  MOV AX,word ptr ES:[BX + 0x9]
  00c9:003c  CMP AX,word ptr [0x10]
  00c9:0040  JBE 0x00c9:004b
  00c9:0042  LES SI,[0x8]
  00c9:0046  ADD AX,word ptr ES:[SI]
  00c9:0049  JMP 0x00c9:005d
  00c9:004b  MOV AX,[0x10]
  00c9:004e  LES BX,[0x8]
  00c9:0052  ADD AX,word ptr ES:[BX]
  00c9:0055  LES BX,[0x4]
  00c9:0059  SUB AX,word ptr ES:[BX + 0x9]
  00c9:005d  MOV [0xe],AX
  00c9:0060  LES BX,[BP + 0x4]
  00c9:0063  MOV AX,[0xc]
  00c9:0066  CMP word ptr ES:[BX],AX
  00c9:0069  JL 0x00c9:0076
  00c9:006b  LES BX,[BP + 0x4]
  00c9:006e  MOV AX,[0xe]
  00c9:0071  CMP word ptr ES:[BX],AX
  00c9:0074  JBE 0x00c9:007e
  00c9:0076  MOV word ptr ES:[BX],AX
  00c9:0079  MOV AX,0xfef1
  00c9:007c  JMP 0x00c9:0081
  00c9:007e  MOV AX,0x2
  00c9:0081  POP BP
  00c9:0082  RET 0x4

FUN_00c9_0085:
  00c9:0085  PUSH BP
  00c9:0086  MOV BP,SP
  00c9:0088  LES BX,[0x0]
  00c9:008c  MOV AX,word ptr ES:[BX + 0x28]
  00c9:0090  SUB AX,word ptr ES:[BX + 0x24]
  00c9:0094  XOR DX,DX
  00c9:0096  DIV word ptr ES:[BX + 0x18]
  00c9:009a  MOV [0x16],AX
  00c9:009d  LES BX,[0x8]
  00c9:00a1  MOV CX,word ptr ES:[BX + 0x6]
  00c9:00a5  CMP AX,CX
  00c9:00a7  JBE 0x00c9:00ad
  00c9:00a9  MOV word ptr [0x16],CX
  00c9:00ad  LES BX,[0x4]
  00c9:00b1  MOV AX,word ptr ES:[BX + 0xb]
  00c9:00b5  CMP AX,word ptr [0x16]
  00c9:00b9  JBE 0x00c9:00c5
  00c9:00bb  LES SI,[0x8]
  00c9:00bf  ADD AX,word ptr ES:[SI + 0x2]
  00c9:00c3  JMP 0x00c9:00d0
  00c9:00c5  MOV AX,[0x16]
  00c9:00c8  LES BX,[0x8]
  00c9:00cc  ADD AX,word ptr ES:[BX + 0x2]
  00c9:00d0  DEC AX
  00c9:00d1  MOV [0x14],AX
  00c9:00d4  LES BX,[0x4]
  00c9:00d8  MOV AX,word ptr ES:[BX + 0xb]
  00c9:00dc  LES BX,[0x8]
  00c9:00e0  ADD AX,word ptr ES:[BX + 0x2]
  00c9:00e4  DEC AX
  00c9:00e5  MOV [0x12],AX
  00c9:00e8  LES BX,[BP + 0x4]
  00c9:00eb  CMP word ptr ES:[BX],AX
  00c9:00ee  JL 0x00c9:00fb
  00c9:00f0  LES BX,[BP + 0x4]
  00c9:00f3  MOV AX,[0x14]
  00c9:00f6  CMP word ptr ES:[BX],AX
  00c9:00f9  JBE 0x00c9:0103
  00c9:00fb  MOV word ptr ES:[BX],AX
  00c9:00fe  MOV AX,0xfef1
  00c9:0101  JMP 0x00c9:0106
  00c9:0103  MOV AX,0x2
  00c9:0106  POP BP
  00c9:0107  RET 0x4

FUN_00c9_010a:
  00c9:010a  PUSH BP
  00c9:010b  MOV BP,SP
  00c9:010d  LES BX,[0x4]
  00c9:0111  MOV AL,byte ptr ES:[BX + 0xd]
  00c9:0115  AND AL,0x1d
  00c9:0117  MOV AH,0x0
  00c9:0119  LES SI,[BP + 0x4]
  00c9:011c  MOV word ptr ES:[SI],AX
  00c9:011f  LES BX,[0x4]
  00c9:0123  MOV AX,word ptr ES:[BX + 0x21]
  00c9:0127  LES SI,[0x8]
  00c9:012b  SUB AX,word ptr ES:[SI]
  00c9:012e  LES BX,[0x0]
  00c9:0132  MOV CX,word ptr ES:[BX + 0x18]
  00c9:0136  MUL CX
  00c9:0138  ADD AX,word ptr ES:[BX + 0x22]
  00c9:013c  LES SI,[BP + 0x4]
  00c9:013f  MOV word ptr ES:[SI + 0x2],AX
  00c9:0143  LES BX,[0x4]
  00c9:0147  MOV AX,word ptr ES:[BX + 0x23]
  00c9:014b  SUB AX,word ptr ES:[BX + 0xb]
  00c9:014f  INC AX
  00c9:0150  LES BX,[0x8]
  00c9:0154  SUB AX,word ptr ES:[BX + 0x2]
  00c9:0158  MUL CX
  00c9:015a  LES BX,[0x0]
  00c9:015e  ADD AX,word ptr ES:[BX + 0x24]
  00c9:0162  LES BX,[BP + 0x4]
  00c9:0165  MOV word ptr ES:[BX + 0x4],AX
  00c9:0169  POP BP
  00c9:016a  RET 0x4

FUN_00c9_016d:
  00c9:016d  PUSH BP
  00c9:016e  MOV BP,SP
  00c9:0170  LES BX,[BP + 0x8]
  00c9:0173  MOV AL,byte ptr ES:[BX + 0x1c]
  00c9:0177  OR AL,AL
  00c9:0179  JZ 0x00c9:018c
  00c9:017b  CMP AL,0x1
  00c9:017d  JZ 0x00c9:018c
  00c9:017f  CMP AL,0x4
  00c9:0181  JZ 0x00c9:018c
  00c9:0183  CMP AL,0x3
  00c9:0185  JZ 0x00c9:018c
  00c9:0187  MOV AX,0xfef0
  00c9:018a  JMP 0x00c9:01ab
  00c9:018c  LES BX,[BP + 0x8]
  00c9:018f  MOV AL,byte ptr ES:[BX + 0x1c]
  00c9:0193  OR AL,AL
  00c9:0195  JZ 0x00c9:019e
  00c9:0197  CMP AL,0x3
  00c9:0199  JZ 0x00c9:019e
  00c9:019b  JMP 0x00c9:0258
  00c9:019e  LES BX,[BP + 0x8]
  00c9:01a1  CMP byte ptr ES:[BX + 0x1d],0x7
  00c9:01a6  JBE 0x00c9:01ae
  00c9:01a8  MOV AX,0xfef2
  00c9:01ab  JMP 0x00c9:0385
  00c9:01ae  MOV AX,0x0
  00c9:01b1  MOV [0x1a],AX
  00c9:01b4  MOV [0x18],AX
  00c9:01b7  LES BX,[BP + 0x8]
  00c9:01ba  MOV BL,byte ptr ES:[BX + 0x1d]
  00c9:01be  MOV BH,0x0
  00c9:01c0  SHL BX,0x1
  00c9:01c2  JMP word ptr CS:[BX + 0x1c7]
  00c9:01d7  LES BX,[BP + 0x8]
  00c9:01da  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:01de  JMP 0x00c9:0236
  00c9:01e0  LES BX,[BP + 0x8]
  00c9:01e3  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:01e7  MOV [0x1a],AX
  00c9:01ea  JMP 0x00c9:0223
  00c9:01ec  LES BX,[BP + 0x8]
  00c9:01ef  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:01f3  JMP 0x00c9:0223
  00c9:01f5  LES BX,[BP + 0x8]
  00c9:01f8  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:01fc  MOV [0x18],AX
  00c9:01ff  JMP 0x00c9:0208
  00c9:0201  LES BX,[BP + 0x8]
  00c9:0204  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:0208  NEG AX
  00c9:020a  JMP 0x00c9:0236
  00c9:020c  LES BX,[BP + 0x8]
  00c9:020f  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:0213  NEG AX
  00c9:0215  MOV [0x18],AX
  00c9:0218  JMP 0x00c9:0236
  00c9:021a  LES BX,[BP + 0x8]
  00c9:021d  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:0221  NEG AX
  00c9:0223  MOV [0x18],AX
  00c9:0226  JMP 0x00c9:0239
  00c9:0228  LES BX,[BP + 0x8]
  00c9:022b  MOV AX,word ptr ES:[BX + 0x1e]
  00c9:022f  PUSH AX
  00c9:0230  NEG AX
  00c9:0232  MOV [0x18],AX
  00c9:0235  POP AX
  00c9:0236  MOV [0x1a],AX
  00c9:0239  LES BX,[0x0]
  00c9:023d  MOV AX,word ptr ES:[BX + 0x18]
  00c9:0241  PUSH AX
  00c9:0242  IMUL word ptr [0x18]
  00c9:0246  LES BX,[BP + 0x4]
  00c9:0249  MOV word ptr ES:[BX + 0x6],AX
  00c9:024d  POP AX
  00c9:024e  IMUL word ptr [0x1a]
  00c9:0252  MOV word ptr ES:[BX + 0x8],AX
  00c9:0256  JMP 0x00c9:02ab
  00c9:0258  LES BX,[BP + 0x8]
  00c9:025b  CMP byte ptr ES:[BX + 0x1c],0x1
  00c9:0260  JNZ 0x00c9:02ae
  00c9:0262  PUSH ES
  00c9:0263  LES SI,[0x0]
  00c9:0267  MOV AX,word ptr ES:[SI + 0x1a]
  00c9:026b  POP ES
  00c9:026c  CMP AX,word ptr ES:[BX + 0x1d]
  00c9:0270  JBE 0x00c9:0282
  00c9:0272  PUSH ES
  00c9:0273  LES SI,[0x0]
  00c9:0277  MOV AX,word ptr ES:[SI + 0x1c]
  00c9:027b  POP ES
  00c9:027c  CMP AX,word ptr ES:[BX + 0x1f]
  00c9:0280  JA 0x00c9:0288
  00c9:0282  MOV AX,0xfef3
  00c9:0285  JMP 0x00c9:0385
  00c9:0288  LES BX,[BP + 0x8]
  00c9:028b  MOV AX,word ptr ES:[BX + 0x1d]
  00c9:028f  LES SI,[BP + 0x4]
  00c9:0292  SUB AX,word ptr ES:[SI + 0x2]
  00c9:0296  MOV word ptr ES:[SI + 0x6],AX
  00c9:029a  PUSH ES
  00c9:029b  LES BX,[BP + 0x8]
  00c9:029e  MOV AX,word ptr ES:[BX + 0x1f]
  00c9:02a2  POP ES
  00c9:02a3  SUB AX,word ptr ES:[SI + 0x4]
  00c9:02a7  MOV word ptr ES:[SI + 0x8],AX
  00c9:02ab  JMP 0x00c9:037a
  00c9:02ae  LES BX,[BP + 0x8]
  00c9:02b1  CMP byte ptr ES:[BX + 0x1c],0x4
  00c9:02b6  JNZ 0x00c9:02ab
  00c9:02b8  MOV AX,word ptr ES:[BX + 0x1d]
  00c9:02bc  MOV [0x1c],AX
  00c9:02bf  LES BX,[0x4]
  00c9:02c3  MOV CX,word ptr ES:[BX + 0x2b]
  00c9:02c7  CMP CX,AX
  00c9:02c9  JBE 0x00c9:02d1
  00c9:02cb  MOV word ptr [0x1c],CX
  00c9:02cf  JMP 0x00c9:02ee
  00c9:02d1  LES BX,[0x4]
  00c9:02d5  MOV AX,word ptr ES:[BX + 0x9]
  00c9:02d9  MUL word ptr ES:[BX + 0x29]
  00c9:02dd  ADD AX,word ptr ES:[BX + 0x2b]
  00c9:02e1  DEC AX
  00c9:02e2  MOV [0x20],AX
  00c9:02e5  CMP AX,word ptr [0x1c]
  00c9:02e9  JNC 0x00c9:02ee
  00c9:02eb  MOV [0x1c],AX
  00c9:02ee  LES BX,[0x4]
  00c9:02f2  MOV AX,[0x1c]
  00c9:02f5  SUB AX,word ptr ES:[BX + 0x2b]
  00c9:02f9  CWD
  00c9:02fa  IDIV word ptr ES:[BX + 0x29]
  00c9:02fe  PUSH ES
  00c9:02ff  LES SI,[0x8]
  00c9:0303  MOV CX,word ptr ES:[SI + 0xb]
  00c9:0307  SUB CX,AX
  00c9:0309  POP ES
  00c9:030a  MOV AX,word ptr ES:[BX + 0x21]
  00c9:030e  SUB AX,CX
  00c9:0310  NEG AX
  00c9:0312  LES SI,[BP + 0x4]
  00c9:0315  MOV word ptr ES:[SI + 0x6],AX
  00c9:0319  LES BX,[BP + 0x8]
  00c9:031c  MOV AX,word ptr ES:[BX + 0x1f]
  00c9:0320  MOV [0x1e],AX
  00c9:0323  LES BX,[0x4]
  00c9:0327  MOV CX,word ptr ES:[BX + 0x27]
  00c9:032b  CMP CX,AX
  00c9:032d  JC 0x00c9:034c
  00c9:032f  LES BX,[0x4]
  00c9:0333  MOV AX,word ptr ES:[BX + 0xb]
  00c9:0337  MUL word ptr ES:[BX + 0x25]
  00c9:033b  MOV CX,word ptr ES:[BX + 0x27]
  00c9:033f  SUB CX,AX
  00c9:0341  INC CX
  00c9:0342  MOV word ptr [0x20],CX
  00c9:0346  CMP CX,word ptr [0x1e]
  00c9:034a  JBE 0x00c9:0350
  00c9:034c  MOV word ptr [0x1e],CX
  00c9:0350  LES BX,[0x4]
  00c9:0354  MOV AX,word ptr ES:[BX + 0x27]
  00c9:0358  SUB AX,word ptr [0x1e]
  00c9:035c  CWD
  00c9:035d  IDIV word ptr ES:[BX + 0x25]
  00c9:0361  PUSH ES
  00c9:0362  LES SI,[0x8]
  00c9:0366  ADD AX,word ptr ES:[SI + 0xd]
  00c9:036a  POP ES
  00c9:036b  MOV CX,word ptr ES:[BX + 0x23]
  00c9:036f  SUB CX,AX
  00c9:0371  NEG CX
  00c9:0373  LES BX,[BP + 0x4]
  00c9:0376  MOV word ptr ES:[BX + 0x8],CX
  00c9:037a  LES BX,[BP + 0x4]
  00c9:037d  PUSH ES
  00c9:037e  PUSH BX
  00c9:037f  CALL 0x00c9:0389
  00c9:0382  MOV AX,0x2
  00c9:0385  POP BP
  00c9:0386  RET 0x8

FUN_00c9_0389:
  00c9:0389  PUSH BP
  00c9:038a  MOV BP,SP
  00c9:038c  LES BX,[0x0]
  00c9:0390  MOV AX,word ptr ES:[BX + 0x18]
  00c9:0394  LES BX,[0x4]
  00c9:0398  PUSH AX
  00c9:0399  MUL word ptr ES:[BX + 0x9]
  00c9:039d  MOV [0x2a],AX
  00c9:03a0  POP AX
  00c9:03a1  MUL word ptr ES:[BX + 0xb]
  00c9:03a5  MOV [0x2c],AX
  00c9:03a8  LES BX,[BP + 0x4]
  00c9:03ab  MOV AX,word ptr ES:[BX + 0x2]
  00c9:03af  MOV [0x26],AX
  00c9:03b2  MOV CX,word ptr ES:[BX + 0x4]
  00c9:03b6  MOV word ptr [0x28],CX
  00c9:03ba  MOV CX,word ptr ES:[BX + 0x6]
  00c9:03be  MOV word ptr [0x22],CX
  00c9:03c2  MOV DX,word ptr ES:[BX + 0x8]
  00c9:03c6  MOV word ptr [0x24],DX
  00c9:03ca  MOV DL,0x0
  00c9:03cc  MOV byte ptr ES:[BX + 0x16],DL
  00c9:03d0  OR CX,CX
  00c9:03d2  JGE 0x00c9:03f8
  00c9:03d4  NEG CX
  00c9:03d6  CMP CX,AX
  00c9:03d8  JBE 0x00c9:03ed
  00c9:03da  MOV byte ptr ES:[BX + 0x16],0xff
  00c9:03df  NEG AX
  00c9:03e1  MOV word ptr ES:[BX + 0x6],AX
  00c9:03e5  MOV DH,0x0
  00c9:03e7  MOV word ptr [0x26],DX
  00c9:03eb  JMP 0x00c9:045d
  00c9:03ed  MOV AX,[0x22]
  00c9:03f0  NEG AX
  00c9:03f2  SUB word ptr [0x26],AX
  00c9:03f6  JMP 0x00c9:045d
  00c9:03f8  CMP word ptr [0x22],0x0
  00c9:03fd  JLE 0x00c9:045d
  00c9:03ff  MOV AX,[0x26]
  00c9:0402  ADD AX,word ptr [0x2a]
  00c9:0406  LES BX,[0x0]
  00c9:040a  CMP AX,word ptr ES:[BX + 0x1c]
  00c9:040e  JBE 0x00c9:041a
  00c9:0410  LES BX,[BP + 0x4]
  00c9:0413  MOV byte ptr ES:[BX + 0x16],0xff
  00c9:0418  JMP 0x00c9:045d
  00c9:041a  LES BX,[0x0]
  00c9:041e  MOV AX,word ptr ES:[BX + 0x1c]
  00c9:0422  MOV CX,word ptr [0x26]
  00c9:0426  SUB AX,CX
  00c9:0428  MOV DX,word ptr [0x2a]
  00c9:042c  SUB AX,DX
  00c9:042e  CMP AX,word ptr [0x22]
  00c9:0432  JNC 0x00c9:0456
  00c9:0434  LES SI,[BP + 0x4]
  00c9:0437  MOV byte ptr ES:[SI + 0x16],0xff
  00c9:043c  LES BX,[0x0]
  00c9:0440  MOV AX,word ptr ES:[BX + 0x1c]
  00c9:0444  SUB AX,DX
  00c9:0446  PUSH AX
  00c9:0447  SUB AX,CX
  00c9:0449  LES BX,[BP + 0x4]
  00c9:044c  MOV word ptr ES:[BX + 0x6],AX
  00c9:0450  POP AX
  00c9:0451  MOV [0x26],AX
  00c9:0454  JMP 0x00c9:045d
  00c9:0456  MOV AX,[0x22]
  00c9:0459  ADD word ptr [0x26],AX
  00c9:045d  MOV AX,[0x24]
  00c9:0460  OR AX,AX
  00c9:0462  JGE 0x00c9:048f
  00c9:0464  NEG AX
  00c9:0466  MOV CX,word ptr [0x28]
  00c9:046a  CMP AX,CX
  00c9:046c  JBE 0x00c9:0484
  00c9:046e  LES BX,[BP + 0x4]
  00c9:0471  MOV byte ptr ES:[BX + 0x16],0xff
  00c9:0476  NEG CX
  00c9:0478  MOV word ptr ES:[BX + 0x8],CX
  00c9:047c  MOV word ptr [0x28],0x0
  00c9:0482  JMP 0x00c9:04f4
  00c9:0484  MOV AX,[0x24]
  00c9:0487  NEG AX
  00c9:0489  SUB word ptr [0x28],AX
  00c9:048d  JMP 0x00c9:04f4
  00c9:048f  CMP word ptr [0x24],0x0
  00c9:0494  JLE 0x00c9:04f4
  00c9:0496  MOV AX,[0x28]
  00c9:0499  ADD AX,word ptr [0x2c]
  00c9:049d  LES BX,[0x0]
  00c9:04a1  CMP AX,word ptr ES:[BX + 0x1a]
  00c9:04a5  JBE 0x00c9:04b1
  00c9:04a7  LES BX,[BP + 0x4]
  00c9:04aa  MOV byte ptr ES:[BX + 0x16],0xff
  00c9:04af  JMP 0x00c9:04f4
  00c9:04b1  LES BX,[0x0]
  00c9:04b5  MOV AX,word ptr ES:[BX + 0x1a]
  00c9:04b9  MOV CX,word ptr [0x28]
  00c9:04bd  SUB AX,CX
  00c9:04bf  MOV DX,word ptr [0x2c]
  00c9:04c3  SUB AX,DX
  00c9:04c5  CMP AX,word ptr [0x24]
  00c9:04c9  JNC 0x00c9:04ed
  00c9:04cb  LES SI,[BP + 0x4]
  00c9:04ce  MOV byte ptr ES:[SI + 0x16],0xff
  00c9:04d3  LES BX,[0x0]
  00c9:04d7  MOV AX,word ptr ES:[BX + 0x1a]
  00c9:04db  SUB AX,DX
  00c9:04dd  PUSH AX
  00c9:04de  SUB AX,CX
  00c9:04e0  LES BX,[BP + 0x4]
  00c9:04e3  MOV word ptr ES:[BX + 0x8],AX
  00c9:04e7  POP AX
  00c9:04e8  MOV [0x28],AX
  00c9:04eb  JMP 0x00c9:04f4
  00c9:04ed  MOV AX,[0x24]
  00c9:04f0  ADD word ptr [0x28],AX
  00c9:04f4  MOV AX,[0x26]
  00c9:04f7  LES BX,[BP + 0x4]
  00c9:04fa  MOV word ptr ES:[BX + 0xa],AX
  00c9:04fe  MOV AX,[0x28]
  00c9:0501  MOV word ptr ES:[BX + 0xc],AX
  00c9:0505  POP BP
  00c9:0506  RET 0x4

FUN_00c9_0509:
  00c9:0509  PUSH BP
  00c9:050a  MOV BP,SP
  00c9:050c  MOV AX,0x0
  00c9:050f  MOV DX,AX
  00c9:0511  LES BX,[BP + 0x4]
  00c9:0514  MOV word ptr ES:[BX + 0x17],AX
  00c9:0518  MOV word ptr ES:[BX + 0x19],DX
  00c9:051c  MOV word ptr ES:[BX + 0x1b],0x0
  00c9:0522  MOV AX,word ptr ES:[BX + 0xe]
  00c9:0526  MOV [0x2e],AX
  00c9:0529  MOV CX,word ptr ES:[BX + 0x10]
  00c9:052d  MOV word ptr [0x30],CX
  00c9:0531  OR AX,AX
  00c9:0533  JNZ 0x00c9:053c
  00c9:0535  OR CX,CX
  00c9:0537  JNZ 0x00c9:053c
  00c9:0539  JMP 0x00c9:06a7
  00c9:053c  LES BX,[0x0]
  00c9:0540  MOV AX,word ptr ES:[BX + 0x3d]
  00c9:0544  MUL word ptr ES:[BX + 0x18]
  00c9:0548  MOV [0x48],AX
  00c9:054b  MOV word ptr [0x46],0x0
  00c9:0551  MOV CX,0x32
  00c9:0554  LES SI,[BP + 0x4]
  00c9:0557  MOV word ptr ES:[SI + 0x17],CX
  00c9:055b  MOV word ptr ES:[SI + 0x19],DS
  00c9:055f  MOV word ptr [0x42],CX
  00c9:0563  MOV word ptr [0x44],DS
  00c9:0567  MOV DX,word ptr [0x2e]
  00c9:056b  OR DX,DX
  00c9:056d  JNZ 0x00c9:0572
  00c9:056f  JMP 0x00c9:0613
  00c9:0572  OR DX,DX
  00c9:0574  JGE 0x00c9:059a
  00c9:0576  LES BX,[0x0]
  00c9:057a  MOV SI,word ptr ES:[BX + 0x26]
  00c9:057e  MOV DI,CX
  00c9:0580  MOV word ptr [DI],SI
  00c9:0582  MOV word ptr [0x3e],SI
  00c9:0586  NEG DX
  00c9:0588  MOV AX,word ptr ES:[BX + 0x43]
  00c9:058c  SUB AX,DX
  00c9:058e  MUL word ptr [0x48]
  00c9:0592  SUB SI,AX
  00c9:0594  MOV word ptr [0x3a],SI
  00c9:0598  JMP 0x00c9:05cf
  00c9:059a  LES BX,[0x0]
  00c9:059e  MOV CX,word ptr ES:[BX + 0x22]
  00c9:05a2  MOV AX,[0x2e]
  00c9:05a5  MOV DX,word ptr [0x48]
  00c9:05a9  MUL DX
  00c9:05ab  PUSH CX
  00c9:05ac  SUB CX,AX
  00c9:05ae  LES SI,[0x42]
  00c9:05b2  MOV word ptr ES:[SI],CX
  00c9:05b5  POP CX
  00c9:05b6  MOV word ptr [0x3a],CX
  00c9:05ba  LES BX,[0x0]
  00c9:05be  MOV AX,word ptr ES:[BX + 0x43]
  00c9:05c2  SUB AX,word ptr [0x2e]
  00c9:05c6  MUL word ptr [0x48]
  00c9:05ca  ADD AX,CX
  00c9:05cc  MOV [0x3e],AX
  00c9:05cf  LES BX,[0x0]
  00c9:05d3  MOV AX,word ptr ES:[BX + 0x24]
  00c9:05d7  LES SI,[0x42]
  00c9:05db  MOV word ptr ES:[SI + 0x2],AX
  00c9:05df  PUSH ES
  00c9:05e0  LES BX,[0x0]
  00c9:05e4  MOV AX,word ptr ES:[BX + 0x28]
  00c9:05e8  POP ES
  00c9:05e9  MOV word ptr ES:[SI + 0x6],AX
  00c9:05ed  MOV AX,[0x2e]
  00c9:05f0  OR AX,AX
  00c9:05f2  JNS 0x00c9:05f6
  00c9:05f4  NEG AX
  00c9:05f6  MUL word ptr [0x48]
  00c9:05fa  ADD AX,word ptr ES:[SI]
  00c9:05fd  MOV word ptr ES:[SI + 0x4],AX
  00c9:0601  MOV AX,0x3a
  00c9:0604  MOV [0x42],AX
  00c9:0607  MOV word ptr [0x44],DS
  00c9:060b  MOV word ptr [0x46],0x1
  00c9:0611  JMP 0x00c9:0625
  00c9:0613  LES BX,[0x0]
  00c9:0617  MOV AX,word ptr ES:[BX + 0x22]
  00c9:061b  MOV [0x32],AX
  00c9:061e  MOV AX,word ptr ES:[BX + 0x26]
  00c9:0622  MOV [0x36],AX
  00c9:0625  MOV AX,[0x30]
  00c9:0628  OR AX,AX
  00c9:062a  JGE 0x00c9:0662
  00c9:062c  CMP word ptr [0x2e],0x0
  00c9:0631  JZ 0x00c9:0641
  00c9:0633  NEG AX
  00c9:0635  MUL word ptr [0x48]
  00c9:0639  ADD word ptr [0x34],AX
  00c9:063d  ADD word ptr [0x38],AX
  00c9:0641  LES BX,[0x0]
  00c9:0645  MOV CX,word ptr ES:[BX + 0x28]
  00c9:0649  LES BX,[0x42]
  00c9:064d  MOV word ptr ES:[BX + 0x2],CX
  00c9:0651  MOV AX,[0x30]
  00c9:0654  NEG AX
  00c9:0656  MUL word ptr [0x48]
  00c9:065a  ADD AX,CX
  00c9:065c  MOV word ptr ES:[BX + 0x6],AX
  00c9:0660  JMP 0x00c9:0699
  00c9:0662  MOV AX,[0x30]
  00c9:0665  OR AX,AX
  00c9:0667  JLE 0x00c9:069d
  00c9:0669  CMP word ptr [0x2e],0x0
  00c9:066e  JZ 0x00c9:067c
  00c9:0670  MUL word ptr [0x48]
  00c9:0674  SUB word ptr [0x34],AX
  00c9:0678  SUB word ptr [0x38],AX
  00c9:067c  LES BX,[0x0]
  00c9:0680  MOV CX,word ptr ES:[BX + 0x24]
  00c9:0684  LES BX,[0x42]
  00c9:0688  MOV word ptr ES:[BX + 0x6],CX
  00c9:068c  MOV AX,[0x30]
  00c9:068f  MUL word ptr [0x48]
  00c9:0693  SUB CX,AX
  00c9:0695  MOV word ptr ES:[BX + 0x2],CX
  00c9:0699  INC word ptr [0x46]
  00c9:069d  MOV AX,[0x46]
  00c9:06a0  LES BX,[BP + 0x4]
  00c9:06a3  MOV word ptr ES:[BX + 0x1b],AX
  00c9:06a7  POP BP
  00c9:06a8  RET 0x4

FUN_00c9_06ab:
  00c9:06ab  PUSH BP
  00c9:06ac  MOV BP,SP
  00c9:06ae  LES BX,[0x0]
  00c9:06b2  LES BX,ES:[BX + 0x2e]
  00c9:06b6  MOV word ptr [0x4a],BX
  00c9:06ba  MOV word ptr [0x4c],ES
  00c9:06be  LES SI,[BP + 0x4]
  00c9:06c1  MOV word ptr ES:[SI + 0x2],0xffff
  00c9:06c7  MOV AX,word ptr ES:[SI]
  00c9:06ca  LES BX,[0x4a]
  00c9:06ce  ADD word ptr ES:[BX + 0xa],AX
  00c9:06d2  POP BP
  00c9:06d3  RET 0x4

FUN_00c9_06d6:
  00c9:06d6  PUSH BP
  00c9:06d7  MOV BP,SP
  00c9:06d9  MOV AX,0x0
  00c9:06dc  MOV [0x54],AX
  00c9:06df  MOV [0x52],AX
  00c9:06e2  MOV [0x50],AX
  00c9:06e5  MOV [0x4e],AX
  00c9:06e8  LES BX,[0x0]
  00c9:06ec  MOV CX,word ptr ES:[BX + 0x3d]
  00c9:06f0  MOV word ptr [0x60],CX
  00c9:06f4  CMP word ptr [BP + 0xe],0x0
  00c9:06f8  JLE 0x00c9:0722
  00c9:06fa  LES BX,[BP + 0x10]
  00c9:06fd  MOV AX,word ptr [BP + 0x6]
  00c9:0700  CMP word ptr ES:[BX + 0x8],AX
  00c9:0704  JBE 0x00c9:0722
  00c9:0706  MOV DX,word ptr ES:[BX + 0xd]
  00c9:070a  ADD DX,word ptr ES:[BX + 0x11]
  00c9:070e  DEC DX
  00c9:070f  PUSH DX
  00c9:0710  MUL CX
  00c9:0712  POP CX
  00c9:0713  SUB CX,AX
  00c9:0715  MOV word ptr [0x4e],CX
  00c9:0719  MOV AX,word ptr [BP + 0x6]
  00c9:071c  MOV word ptr ES:[BX + 0x8],AX
  00c9:0720  JMP 0x00c9:0746
  00c9:0722  CMP word ptr [BP + 0xe],0x0
  00c9:0726  JGE 0x00c9:0746
  00c9:0728  LES BX,[BP + 0x10]
  00c9:072b  MOV AX,word ptr [BP + 0xa]
  00c9:072e  CMP word ptr ES:[BX + 0x4],AX
  00c9:0732  JNC 0x00c9:0746
  00c9:0734  MUL word ptr [0x60]
  00c9:0738  SUB AX,word ptr ES:[BX + 0xd]
  00c9:073c  MOV [0x50],AX
  00c9:073f  MOV AX,word ptr [BP + 0xa]
  00c9:0742  MOV word ptr ES:[BX + 0x4],AX
  00c9:0746  CMP word ptr [BP + 0xc],0x0
  00c9:074a  JLE 0x00c9:0774
  00c9:074c  LES BX,[BP + 0x10]
  00c9:074f  MOV AX,word ptr [BP + 0x4]
  00c9:0752  CMP word ptr ES:[BX + 0xa],AX
  00c9:0756  JBE 0x00c9:0774
  00c9:0758  MOV CX,word ptr ES:[BX + 0xf]
  00c9:075c  ADD CX,word ptr ES:[BX + 0x13]
  00c9:0760  DEC CX
  00c9:0761  MUL word ptr [0x60]
  00c9:0765  SUB CX,AX
  00c9:0767  MOV word ptr [0x52],CX
  00c9:076b  MOV AX,word ptr [BP + 0x4]
  00c9:076e  MOV word ptr ES:[BX + 0xa],AX
  00c9:0772  JMP 0x00c9:0798
  00c9:0774  CMP word ptr [BP + 0xc],0x0
  00c9:0778  JGE 0x00c9:0798
  00c9:077a  LES BX,[BP + 0x10]
  00c9:077d  MOV AX,word ptr [BP + 0x8]
  00c9:0780  CMP word ptr ES:[BX + 0x6],AX
  00c9:0784  JNC 0x00c9:0798
  00c9:0786  MUL word ptr [0x60]
  00c9:078a  SUB AX,word ptr ES:[BX + 0xf]
  00c9:078e  MOV [0x54],AX
  00c9:0791  MOV AX,word ptr [BP + 0x8]
  00c9:0794  MOV word ptr ES:[BX + 0x6],AX
  00c9:0798  CMP word ptr [0x50],0x0
  00c9:079d  JNZ 0x00c9:07b7
  00c9:079f  CMP word ptr [0x4e],0x0
  00c9:07a4  JNZ 0x00c9:07b7
  00c9:07a6  CMP word ptr [0x52],0x0
  00c9:07ab  JNZ 0x00c9:07b7
  00c9:07ad  CMP word ptr [0x54],0x0
  00c9:07b2  JNZ 0x00c9:07b7
  00c9:07b4  JMP 0x00c9:090c
  00c9:07b7  MOV AX,[0x4e]
  00c9:07ba  ADD AX,word ptr [0x50]
  00c9:07be  MOV [0x5c],AX
  00c9:07c1  LES BX,[BP + 0x10]
  00c9:07c4  CMP word ptr ES:[BX + 0x11],AX
  00c9:07c8  JA 0x00c9:07d2
  00c9:07ca  MOV word ptr [0x58],0x0
  00c9:07d0  JMP 0x00c9:07e0
  00c9:07d2  LES BX,[BP + 0x10]
  00c9:07d5  MOV AX,word ptr ES:[BX + 0x11]
  00c9:07d9  SUB AX,word ptr [0x5c]
  00c9:07dd  MOV [0x58],AX
  00c9:07e0  MOV AX,[0x52]
  00c9:07e3  ADD AX,word ptr [0x54]
  00c9:07e7  MOV [0x5e],AX
  00c9:07ea  LES BX,[BP + 0x10]
  00c9:07ed  CMP word ptr ES:[BX + 0x13],AX
  00c9:07f1  JA 0x00c9:07fb
  00c9:07f3  MOV word ptr [0x5a],0x0
  00c9:07f9  JMP 0x00c9:0809
  00c9:07fb  LES BX,[BP + 0x10]
  00c9:07fe  MOV AX,word ptr ES:[BX + 0x13]
  00c9:0802  SUB AX,word ptr [0x5e]
  00c9:0806  MOV [0x5a],AX
  00c9:0809  CMP word ptr [0x58],0x0
  00c9:080e  JZ 0x00c9:0817
  00c9:0810  CMP word ptr [0x5a],0x0
  00c9:0815  JNZ 0x00c9:0822
  00c9:0817  LES BX,[BP + 0x10]
  00c9:081a  PUSH ES
  00c9:081b  PUSH BX
  00c9:081c  CALL 0x00c9:06ab
  00c9:081f  JMP 0x00c9:0986
  00c9:0822  LES AX,[BP + 0x10]
  00c9:0825  PUSH ES
  00c9:0826  PUSH AX
  00c9:0827  MOV BX,AX
  00c9:0829  MOV AX,[0x54]
  00c9:082c  MUL word ptr ES:[BX + 0x11]
  00c9:0830  ADD AX,0x15
  00c9:0833  PUSH AX
  00c9:0834  CALLF 0x01e2:0002
  00c9:0839  MOV word ptr [0x62],BX
  00c9:083d  MOV word ptr [0x64],ES
  00c9:0841  LES BX,[BP + 0x10]
  00c9:0844  PUSH ES
  00c9:0845  PUSH BX
  00c9:0846  MOV AX,0x15
  00c9:0849  PUSH AX
  00c9:084a  CALLF 0x01e2:0002
  00c9:084f  MOV word ptr [0x66],BX
  00c9:0853  MOV word ptr [0x68],ES
  00c9:0857  MOV word ptr [0x56],0x1
  00c9:085d  MOV AX,[0x56]
  00c9:0860  CMP AX,word ptr [0x5a]
  00c9:0864  JA 0x00c9:08c0
  00c9:0866  MOV SI,word ptr [0x50]
  00c9:086a  SHL SI,0x1
  00c9:086c  LES BX,[0x62]
  00c9:0870  LEA SI,[BX + SI]
  00c9:0872  PUSH ES
  00c9:0873  LES DI,[0x66]
  00c9:0877  MOV CX,word ptr [0x58]
  00c9:087b  PUSH DS
  00c9:087c  MOV DS,word ptr [BP + -0x2]
  00c9:087f  CLD
  00c9:0880  MOVSW.REP ES:DI,SI
  00c9:0882  POP DS
  00c9:0883  POP CX
  00c9:0884  LES BX,[0x66]
  00c9:0888  PUSH ES
  00c9:0889  PUSH BX
  00c9:088a  MOV AX,[0x58]
  00c9:088d  SHL AX,0x1
  00c9:088f  PUSH AX
  00c9:0890  CALLF 0x01e2:0002
  00c9:0895  MOV word ptr [0x66],BX
  00c9:0899  MOV word ptr [0x68],ES
  00c9:089d  LES BX,[0x62]
  00c9:08a1  PUSH ES
  00c9:08a2  PUSH BX
  00c9:08a3  LES BX,[BP + 0x10]
  00c9:08a6  MOV AX,word ptr ES:[BX + 0x11]
  00c9:08aa  SHL AX,0x1
  00c9:08ac  PUSH AX
  00c9:08ad  CALLF 0x01e2:0002
  00c9:08b2  MOV word ptr [0x62],BX
  00c9:08b6  MOV word ptr [0x64],ES
  00c9:08ba  INC word ptr [0x56]
  00c9:08be  JMP 0x00c9:085d
  00c9:08c0  MOV AX,[0x58]
  00c9:08c3  LES BX,[BP + 0x10]
  00c9:08c6  MOV word ptr ES:[BX + 0x11],AX
  00c9:08ca  MOV CX,word ptr [0x5a]
  00c9:08ce  MOV word ptr ES:[BX + 0x13],CX
  00c9:08d2  MOV DX,word ptr [0x50]
  00c9:08d6  ADD word ptr ES:[BX + 0xd],DX
  00c9:08da  MOV DX,word ptr [0x54]
  00c9:08de  ADD word ptr ES:[BX + 0xf],DX
  00c9:08e2  MOV DX,word ptr ES:[BX]
  00c9:08e5  MOV SI,0x15
  00c9:08e8  SUB DX,SI
  00c9:08ea  PUSH DX
  00c9:08eb  MUL CX
  00c9:08ed  SHL AX,0x1
  00c9:08ef  POP CX
  00c9:08f0  SUB CX,AX
  00c9:08f2  LES DI,[0x66]
  00c9:08f6  MOV word ptr ES:[DI],CX
  00c9:08f9  LES BX,[BP + 0x10]
  00c9:08fc  SUB word ptr ES:[BX],CX
  00c9:08ff  CMP CX,SI
  00c9:0901  JBE 0x00c9:090c
  00c9:0903  LES BX,[0x66]
  00c9:0907  PUSH ES
  00c9:0908  PUSH BX
  00c9:0909  CALL 0x00c9:06ab
  00c9:090c  MOV AX,word ptr [BP + 0xe]
  00c9:090f  OR AX,AX
  00c9:0911  JLE 0x00c9:092b
  00c9:0913  MUL word ptr [0x60]
  00c9:0917  LES BX,[BP + 0x10]
  00c9:091a  ADD word ptr ES:[BX + 0xd],AX
  00c9:091e  MOV AX,word ptr [BP + 0xe]
  00c9:0921  ADD word ptr ES:[BX + 0x4],AX
  00c9:0925  ADD word ptr ES:[BX + 0x8],AX
  00c9:0929  JMP 0x00c9:0949
  00c9:092b  MOV AX,word ptr [BP + 0xe]
  00c9:092e  OR AX,AX
  00c9:0930  JGE 0x00c9:0949
  00c9:0932  NEG AX
  00c9:0934  PUSH AX
  00c9:0935  MUL word ptr [0x60]
  00c9:0939  LES BX,[BP + 0x10]
  00c9:093c  SUB word ptr ES:[BX + 0xd],AX
  00c9:0940  POP AX
  00c9:0941  SUB word ptr ES:[BX + 0x4],AX
  00c9:0945  SUB word ptr ES:[BX + 0x8],AX
  00c9:0949  MOV AX,word ptr [BP + 0xc]
  00c9:094c  OR AX,AX
  00c9:094e  JLE 0x00c9:0968
  00c9:0950  MUL word ptr [0x60]
  00c9:0954  LES BX,[BP + 0x10]
  00c9:0957  ADD word ptr ES:[BX + 0xf],AX
  00c9:095b  MOV AX,word ptr [BP + 0xc]
  00c9:095e  ADD word ptr ES:[BX + 0x6],AX
  00c9:0962  ADD word ptr ES:[BX + 0xa],AX
  00c9:0966  JMP 0x00c9:0986
  00c9:0968  MOV AX,word ptr [BP + 0xc]
  00c9:096b  OR AX,AX
  00c9:096d  JGE 0x00c9:0986
  00c9:096f  NEG AX
  00c9:0971  PUSH AX
  00c9:0972  MUL word ptr [0x60]
  00c9:0976  LES BX,[BP + 0x10]
  00c9:0979  SUB word ptr ES:[BX + 0xf],AX
  00c9:097d  POP AX
  00c9:097e  SUB word ptr ES:[BX + 0x6],AX
  00c9:0982  SUB word ptr ES:[BX + 0xa],AX
  00c9:0986  POP BP
  00c9:0987  RET 0x10

FUN_00c9_098a:
  00c9:098a  PUSH BP
  00c9:098b  MOV BP,SP
  00c9:098d  LES BX,[0x0]
  00c9:0991  LES BX,ES:[BX + 0x2e]
  00c9:0995  MOV word ptr [0x6a],BX
  00c9:0999  MOV word ptr [0x6c],ES
  00c9:099d  LES AX,ES:[BX]
  00c9:09a0  MOV [0x6e],AX
  00c9:09a3  MOV word ptr [0x70],ES
  00c9:09a7  MOV DI,ES
  00c9:09a9  OR DI,AX
  00c9:09ab  JZ 0x00c9:09bd
  00c9:09ad  LES BX,[0x6a]
  00c9:09b1  MOV AX,word ptr ES:[BX + 0x4]
  00c9:09b5  OR AX,AX
  00c9:09b7  JZ 0x00c9:09bd
  00c9:09b9  CMP AX,word ptr ES:[BX + 0xa]
  00c9:09bd  JNZ 0x00c9:09c2
  00c9:09bf  JMP 0x00c9:0aae
  00c9:09c2  MOV CX,word ptr [BP + 0xe]
  00c9:09c5  MOV AX,word ptr [BP + 0xa]
  00c9:09c8  CMP CX,AX
  00c9:09ca  JBE 0x00c9:09d6
  00c9:09cc  MOV word ptr [0x76],CX
  00c9:09d0  MOV word ptr [BP + 0xe],AX
  00c9:09d3  MOV word ptr [BP + 0xa],CX
  00c9:09d6  MOV CX,word ptr [BP + 0xc]
  00c9:09d9  MOV AX,word ptr [BP + 0x8]
  00c9:09dc  CMP CX,AX
  00c9:09de  JBE 0x00c9:09ea
  00c9:09e0  MOV word ptr [0x76],CX
  00c9:09e4  MOV word ptr [BP + 0xc],AX
  00c9:09e7  MOV word ptr [BP + 0x8],CX
  00c9:09ea  LES BX,[0x6e]
  00c9:09ee  PUSH ES
  00c9:09ef  PUSH BX
  00c9:09f0  LES BX,[0x6a]
  00c9:09f4  PUSH word ptr ES:[BX + 0x6]
  00c9:09f8  CALLF 0x01e2:0002
  00c9:09fd  MOV word ptr [0x6e],BX
  00c9:0a01  MOV word ptr [0x70],ES
  00c9:0a05  LES BX,[0x6a]
  00c9:0a09  LES BX,ES:[BX]
  00c9:0a0c  PUSH ES
  00c9:0a0d  PUSH BX
  00c9:0a0e  LES BX,[0x6a]
  00c9:0a12  PUSH word ptr ES:[BX + 0x4]
  00c9:0a16  CALLF 0x01e2:0002
  00c9:0a1b  MOV word ptr [0x72],BX
  00c9:0a1f  MOV word ptr [0x74],ES
  00c9:0a23  LES AX,[0x6e]
  00c9:0a27  MOV SI,ES
  00c9:0a29  CMP SI,word ptr [0x74]
  00c9:0a2d  JNZ 0x00c9:0a33
  00c9:0a2f  CMP AX,word ptr [0x72]
  00c9:0a33  JNC 0x00c9:0aae
  00c9:0a35  MOV BX,AX
  00c9:0a37  MOV CX,word ptr ES:[BX]
  00c9:0a3a  MOV word ptr [0x78],CX
  00c9:0a3e  CMP CX,0x15
  00c9:0a41  JBE 0x00c9:0a94
  00c9:0a43  CMP word ptr ES:[BX + 0x2],-0x1
  00c9:0a48  JZ 0x00c9:0a94
  00c9:0a4a  MOV CX,word ptr ES:[BX + 0x8]
  00c9:0a4e  CMP CX,word ptr [BP + 0xe]
  00c9:0a51  JC 0x00c9:0a6e
  00c9:0a53  MOV CX,word ptr ES:[BX + 0x4]
  00c9:0a57  CMP CX,word ptr [BP + 0xa]
  00c9:0a5a  JA 0x00c9:0a6e
  00c9:0a5c  MOV CX,word ptr ES:[BX + 0xa]
  00c9:0a60  CMP CX,word ptr [BP + 0xc]
  00c9:0a63  JC 0x00c9:0a6e
  00c9:0a65  MOV AX,word ptr ES:[BX + 0x6]
  00c9:0a69  CMP AX,word ptr [BP + 0x8]
  00c9:0a6c  JBE 0x00c9:0a79
  00c9:0a6e  LES BX,[0x6e]
  00c9:0a72  PUSH ES
  00c9:0a73  PUSH BX
  00c9:0a74  CALL 0x00c9:06ab
  00c9:0a77  JMP 0x00c9:0a94
  00c9:0a79  LES BX,[0x6e]
  00c9:0a7d  PUSH ES
  00c9:0a7e  PUSH BX
  00c9:0a7f  PUSH word ptr [BP + 0x6]
  00c9:0a82  PUSH word ptr [BP + 0x4]
  00c9:0a85  PUSH word ptr [BP + 0xe]
  00c9:0a88  PUSH word ptr [BP + 0xc]
  00c9:0a8b  PUSH word ptr [BP + 0xa]
  00c9:0a8e  PUSH word ptr [BP + 0x8]
  00c9:0a91  CALL 0x00c9:06d6
  00c9:0a94  LES BX,[0x6e]
  00c9:0a98  PUSH ES
  00c9:0a99  PUSH BX
  00c9:0a9a  PUSH word ptr [0x78]
  00c9:0a9e  CALLF 0x01e2:0002
  00c9:0aa3  MOV word ptr [0x6e],BX
  00c9:0aa7  MOV word ptr [0x70],ES
  00c9:0aab  JMP 0x00c9:0a23
  00c9:0aae  POP BP
  00c9:0aaf  RET 0xc

FUN_00c9_0ab2:
  00c9:0ab2  PUSH BP
  00c9:0ab3  MOV BP,SP
  00c9:0ab5  MOV AX,0x1
  00c9:0ab8  MOV [0x8c],AX
  00c9:0abb  MOV [0x8a],AX
  00c9:0abe  CMP word ptr [BP + 0x6],0x0
  00c9:0ac2  JNZ 0x00c9:0acc
  00c9:0ac4  MOV word ptr [0x7a],0x0
  00c9:0aca  JMP 0x00c9:0af8
  00c9:0acc  MOV AX,word ptr [BP + 0x6]
  00c9:0acf  OR AX,AX
  00c9:0ad1  JLE 0x00c9:0af0
  00c9:0ad3  MOV word ptr [0x8a],0xffff
  00c9:0ad9  MOV word ptr [0x7c],0x0
  00c9:0adf  LES BX,[0x0]
  00c9:0ae3  MOV CX,word ptr ES:[BX + 0x43]
  00c9:0ae7  SUB CX,AX
  00c9:0ae9  DEC CX
  00c9:0aea  MOV word ptr [0x7a],CX
  00c9:0aee  JMP 0x00c9:0b04
  00c9:0af0  MOV AX,word ptr [BP + 0x6]
  00c9:0af3  NEG AX
  00c9:0af5  MOV [0x7a],AX
  00c9:0af8  LES BX,[0x0]
  00c9:0afc  MOV AX,word ptr ES:[BX + 0x43]
  00c9:0b00  DEC AX
  00c9:0b01  MOV [0x7c],AX
  00c9:0b04  CMP word ptr [BP + 0x4],0x0
  00c9:0b08  JNZ 0x00c9:0b12
  00c9:0b0a  MOV word ptr [0x7e],0x0
  00c9:0b10  JMP 0x00c9:0b3e
  00c9:0b12  MOV AX,word ptr [BP + 0x4]
  00c9:0b15  OR AX,AX
  00c9:0b17  JLE 0x00c9:0b36
  00c9:0b19  MOV word ptr [0x8c],0xffff
  00c9:0b1f  MOV word ptr [0x80],0x0
  00c9:0b25  LES BX,[0x0]
  00c9:0b29  MOV CX,word ptr ES:[BX + 0x45]
  00c9:0b2d  SUB CX,AX
  00c9:0b2f  DEC CX
  00c9:0b30  MOV word ptr [0x7e],CX
  00c9:0b34  JMP 0x00c9:0b4a
  00c9:0b36  MOV AX,word ptr [BP + 0x4]
  00c9:0b39  NEG AX
  00c9:0b3b  MOV [0x7e],AX
  00c9:0b3e  LES BX,[0x0]
  00c9:0b42  MOV AX,word ptr ES:[BX + 0x45]
  00c9:0b46  DEC AX
  00c9:0b47  MOV [0x80],AX
  00c9:0b4a  LES BX,[0x0]
  00c9:0b4e  MOV AL,byte ptr ES:[BX + 0x14]
  00c9:0b52  MOV [0x114],AL
  00c9:0b55  MOV AL,byte ptr ES:[BX + 0x15]
  00c9:0b59  MOV [0x115],AL
  00c9:0b5c  MOV AX,word ptr ES:[BX + 0x3d]
  00c9:0b60  MOV [0x11e],AX
  00c9:0b63  MOV [0x120],AX
  00c9:0b66  MOV byte ptr [0x122],0x0
  00c9:0b6b  MOV AX,[0x7e]
  00c9:0b6e  MOV [0x84],AX
  00c9:0b71  MOV AX,[0x8c]
  00c9:0b74  MOV [0xf4],AX
  00c9:0b77  MOV CX,word ptr [0x80]
  00c9:0b7b  MOV word ptr [0xf2],CX
  00c9:0b7f  RCL AX,0x1
  00c9:0b81  JC 0x00c9:0b8c
  00c9:0b83  CMP word ptr [0x84],CX
  00c9:0b87  JLE 0x00c9:0b95
  00c9:0b89  JMP 0x00c9:0c23
  00c9:0b8c  MOV AX,[0x84]
  00c9:0b8f  CMP AX,word ptr [0xf2]
  00c9:0b93  JL 0x00c9:0b89
  00c9:0b95  MOV AX,word ptr [BP + 0x4]
  00c9:0b98  ADD AX,word ptr [0x84]
  00c9:0b9c  MOV [0x88],AX
  00c9:0b9f  MOV AX,[0x7a]
  00c9:0ba2  MOV [0x82],AX
  00c9:0ba5  MOV AX,[0x8a]
  00c9:0ba8  MOV [0xf8],AX
  00c9:0bab  MOV CX,word ptr [0x7c]
  00c9:0baf  MOV word ptr [0xf6],CX
  00c9:0bb3  RCL AX,0x1
  00c9:0bb5  JC 0x00c9:0bbf
  00c9:0bb7  CMP word ptr [0x82],CX
  00c9:0bbb  JLE 0x00c9:0bc8
  00c9:0bbd  JMP 0x00c9:0c19
  00c9:0bbf  MOV AX,[0x82]
  00c9:0bc2  CMP AX,word ptr [0xf6]
  00c9:0bc6  JL 0x00c9:0c19
  00c9:0bc8  MOV AX,word ptr [BP + 0x6]
  00c9:0bcb  MOV CX,word ptr [0x82]
  00c9:0bcf  ADD AX,CX
  00c9:0bd1  MOV [0x86],AX
  00c9:0bd4  LES BX,[0x0]
  00c9:0bd8  MOV AX,word ptr ES:[BX + 0x3d]
  00c9:0bdc  PUSH AX
  00c9:0bdd  MUL CX
  00c9:0bdf  MOV [0x116],AX
  00c9:0be2  POP CX
  00c9:0be3  MOV AX,[0x84]
  00c9:0be6  MUL CX
  00c9:0be8  MOV [0x118],AX
  00c9:0beb  MOV AX,[0x86]
  00c9:0bee  MUL CX
  00c9:0bf0  MOV [0x11a],AX
  00c9:0bf3  MOV AX,CX
  00c9:0bf5  MUL word ptr [0x88]
  00c9:0bf9  MOV [0x11c],AX
  00c9:0bfc  MOV AX,0xfa
  00c9:0bff  PUSH DS
  00c9:0c00  PUSH AX
  00c9:0c01  CALLF 0x01f8:007e
  00c9:0c06  CMP AX,-0x1
  00c9:0c09  JG 0x00c9:0c10
  00c9:0c0b  MOV AX,0xfeee
  00c9:0c0e  JMP 0x00c9:0c3f
  00c9:0c10  MOV AX,[0xf8]
  00c9:0c13  ADD word ptr [0x82],AX
  00c9:0c17  JMP 0x00c9:0ba5
  00c9:0c19  MOV AX,[0xf4]
  00c9:0c1c  ADD word ptr [0x84],AX
  00c9:0c20  JMP 0x00c9:0b71
  00c9:0c23  PUSH word ptr [0x7a]
  00c9:0c27  PUSH word ptr [0x7e]
  00c9:0c2b  PUSH word ptr [0x7c]
  00c9:0c2f  PUSH word ptr [0x80]
  00c9:0c33  PUSH word ptr [BP + 0x6]
  00c9:0c36  PUSH word ptr [BP + 0x4]
  00c9:0c39  CALL 0x00c9:098a
  00c9:0c3c  MOV AX,0x2
  00c9:0c3f  POP BP
  00c9:0c40  RET 0x4

FUN_00c9_0c43:
  00c9:0c43  PUSH BP
  00c9:0c44  MOV BP,SP
  00c9:0c46  LES BX,[0x0]
  00c9:0c4a  MOV AX,word ptr ES:[BX + 0x3d]
  00c9:0c4e  MUL word ptr ES:[BX + 0x18]
  00c9:0c52  MOV [0xa0],AX
  00c9:0c55  PUSH AX
  00c9:0c56  MOV AX,word ptr ES:[BX + 0x22]
  00c9:0c5a  POP CX
  00c9:0c5b  XOR DX,DX
  00c9:0c5d  DIV CX
  00c9:0c5f  MOV [0x98],AX
  00c9:0c62  MOV AX,word ptr ES:[BX + 0x24]
  00c9:0c66  XOR DX,DX
  00c9:0c68  DIV CX
  00c9:0c6a  MOV [0x9a],AX
  00c9:0c6d  MOV DX,word ptr ES:[BX + 0x43]
  00c9:0c71  MOV AX,[0x98]
  00c9:0c74  ADD DX,AX
  00c9:0c76  MOV word ptr [0x9c],DX
  00c9:0c7a  MOV DX,word ptr ES:[BX + 0x45]
  00c9:0c7e  MOV BX,word ptr [0x9a]
  00c9:0c82  ADD DX,BX
  00c9:0c84  MOV word ptr [0x9e],DX
  00c9:0c88  LES SI,[BP + 0x4]
  00c9:0c8b  MOV AX,word ptr ES:[SI + 0xa]
  00c9:0c8f  XOR DX,DX
  00c9:0c91  DIV CX
  00c9:0c93  MOV [0x94],AX
  00c9:0c96  MOV AX,word ptr ES:[SI + 0xc]
  00c9:0c9a  XOR DX,DX
  00c9:0c9c  DIV CX
  00c9:0c9e  MOV [0x96],AX
  00c9:0ca1  MOV CX,word ptr [0x98]
  00c9:0ca5  SUB CX,word ptr [0x94]
  00c9:0ca9  MOV word ptr [0x90],CX
  00c9:0cad  SUB BX,AX
  00c9:0caf  MOV word ptr [0x92],BX
  00c9:0cb3  OR CX,CX
  00c9:0cb5  JLE 0x00c9:0cc9
  00c9:0cb7  MOV AX,[0x98]
  00c9:0cba  CMP CX,AX
  00c9:0cbc  JBE 0x00c9:0cc9
  00c9:0cbe  MOV [0x90],AX
  00c9:0cc1  MOV word ptr [0x94],0x0
  00c9:0cc7  JMP 0x00c9:0cf5
  00c9:0cc9  MOV AX,[0x90]
  00c9:0ccc  OR AX,AX
  00c9:0cce  JGE 0x00c9:0cf5
  00c9:0cd0  NEG AX
  00c9:0cd2  LES BX,[0x0]
  00c9:0cd6  MOV CX,word ptr ES:[BX + 0x3f]
  00c9:0cda  MOV DX,word ptr [0x9c]
  00c9:0cde  SUB CX,DX
  00c9:0ce0  CMP AX,CX
  00c9:0ce2  JBE 0x00c9:0cf5
  00c9:0ce4  MOV AX,word ptr ES:[BX + 0x3f]
  00c9:0ce8  NEG CX
  00c9:0cea  MOV word ptr [0x90],CX
  00c9:0cee  SUB AX,word ptr ES:[BX + 0x43]
  00c9:0cf2  MOV [0x94],AX
  00c9:0cf5  MOV AX,[0x92]
  00c9:0cf8  OR AX,AX
  00c9:0cfa  JLE 0x00c9:0d10
  00c9:0cfc  MOV CX,word ptr [0x9a]
  00c9:0d00  CMP AX,CX
  00c9:0d02  JBE 0x00c9:0d10
  00c9:0d04  MOV word ptr [0x92],CX
  00c9:0d08  MOV word ptr [0x96],0x0
  00c9:0d0e  JMP 0x00c9:0d3c
  00c9:0d10  MOV AX,[0x92]
  00c9:0d13  OR AX,AX
  00c9:0d15  JGE 0x00c9:0d3c
  00c9:0d17  NEG AX
  00c9:0d19  LES BX,[0x0]
  00c9:0d1d  MOV CX,word ptr ES:[BX + 0x41]
  00c9:0d21  MOV DX,word ptr [0x9e]
  00c9:0d25  SUB CX,DX
  00c9:0d27  CMP AX,CX
  00c9:0d29  JBE 0x00c9:0d3c
  00c9:0d2b  MOV AX,word ptr ES:[BX + 0x41]
  00c9:0d2f  NEG CX
  00c9:0d31  MOV word ptr [0x92],CX
  00c9:0d35  SUB AX,word ptr ES:[BX + 0x45]
  00c9:0d39  MOV [0x96],AX
  00c9:0d3c  MOV AX,[0x90]
  00c9:0d3f  LES BX,[BP + 0x4]
  00c9:0d42  MOV word ptr ES:[BX + 0xe],AX
  00c9:0d46  MOV CX,word ptr [0x92]
  00c9:0d4a  MOV word ptr ES:[BX + 0x10],CX
  00c9:0d4e  MOV DX,word ptr [0x94]
  00c9:0d52  MOV word ptr ES:[BX + 0x12],DX
  00c9:0d56  MOV DX,word ptr [0x96]
  00c9:0d5a  MOV word ptr ES:[BX + 0x14],DX
  00c9:0d5e  OR AX,AX
  00c9:0d60  JNS 0x00c9:0d64
  00c9:0d62  NEG AX
  00c9:0d64  LES BX,[0x0]
  00c9:0d68  CMP AX,word ptr ES:[BX + 0x43]
  00c9:0d6c  JNC 0x00c9:0d7a
  00c9:0d6e  OR CX,CX
  00c9:0d70  JNS 0x00c9:0d74
  00c9:0d72  NEG CX
  00c9:0d74  CMP CX,word ptr ES:[BX + 0x45]
  00c9:0d78  JC 0x00c9:0d84
  00c9:0d7a  LES BX,[BP + 0x4]
  00c9:0d7d  MOV byte ptr ES:[BX + 0x1d],0x0
  00c9:0d82  JMP 0x00c9:0d94
  00c9:0d84  LES BX,[BP + 0x4]
  00c9:0d87  PUSH ES
  00c9:0d88  PUSH BX
  00c9:0d89  CALL 0x00c9:0509
  00c9:0d8c  LES BX,[BP + 0x4]
  00c9:0d8f  MOV byte ptr ES:[BX + 0x1d],0xff
  00c9:0d94  LES BX,[BP + 0x4]
  00c9:0d97  MOV AX,word ptr ES:[BX + 0x12]
  00c9:0d9b  MOV CX,word ptr [0xa0]
  00c9:0d9f  MUL CX
  00c9:0da1  LES SI,[0x0]
  00c9:0da5  MOV word ptr ES:[SI + 0x22],AX
  00c9:0da9  XCHG AX,CX
  00c9:0daa  LES BX,[BP + 0x4]
  00c9:0dad  MUL word ptr ES:[BX + 0x14]
  00c9:0db1  LES BX,[0x0]
  00c9:0db5  MOV word ptr ES:[BX + 0x24],AX
  00c9:0db9  ADD CX,word ptr ES:[BX + 0x20]
  00c9:0dbd  MOV word ptr ES:[BX + 0x26],CX
  00c9:0dc1  ADD AX,word ptr ES:[BX + 0x1e]
  00c9:0dc5  MOV word ptr ES:[BX + 0x28],AX
  00c9:0dc9  POP BP
  00c9:0dca  RET 0x4

FUN_00c9_0dcd:
  00c9:0dcd  PUSH BP
  00c9:0dce  MOV BP,SP
  00c9:0dd0  LES BX,[BP + 0x4]
  00c9:0dd3  CMP byte ptr ES:[BX + 0x1d],0xff
  00c9:0dd8  JZ 0x00c9:0ddd
  00c9:0dda  JMP 0x00c9:0e90
  00c9:0ddd  CMP word ptr ES:[BX + 0x1b],0x0
  00c9:0de2  JNZ 0x00c9:0de7
  00c9:0de4  JMP 0x00c9:0f13
  00c9:0de7  LES BX,[0x0]
  00c9:0deb  PUSH word ptr ES:[BX + 0x14]
  00c9:0def  MOV AL,0x1
  00c9:0df1  PUSH AX
  00c9:0df2  CALLF 0x01f8:0048
  00c9:0df7  LES BX,[BP + 0x4]
  00c9:0dfa  PUSH word ptr ES:[BX + 0xe]
  00c9:0dfe  PUSH word ptr ES:[BX + 0x10]
  00c9:0e02  CALL 0x00c9:0ab2
  00c9:0e05  MOV [0xa4],AX
  00c9:0e08  CMP AX,-0x1
  00c9:0e0b  JG 0x00c9:0e23
  00c9:0e0d  LES BX,[0x0]
  00c9:0e11  PUSH word ptr ES:[BX + 0x14]
  00c9:0e15  MOV AL,0x0
  00c9:0e17  PUSH AX
  00c9:0e18  CALLF 0x01f8:0048
  00c9:0e1d  MOV AX,[0xa4]
  00c9:0e20  JMP 0x00c9:0f16
  00c9:0e23  LES AX,[0x0]
  00c9:0e27  PUSH ES
  00c9:0e28  PUSH AX
  00c9:0e29  MOV BX,AX
  00c9:0e2b  LEA AX,[BX + 0x22]
  00c9:0e2e  PUSH ES
  00c9:0e2f  PUSH AX
  00c9:0e30  LES BX,[BP + 0x4]
  00c9:0e33  LES BX,ES:[BX + 0x17]
  00c9:0e37  PUSH ES
  00c9:0e38  PUSH BX
  00c9:0e39  LES BX,[BP + 0x4]
  00c9:0e3c  PUSH word ptr ES:[BX + 0x1b]
  00c9:0e40  CALLF 0x00c5:0144
  00c9:0e45  LES BX,[0x0]
  00c9:0e49  PUSH word ptr ES:[BX + 0x14]
  00c9:0e4d  MOV AL,0x0
  00c9:0e4f  PUSH AX
  00c9:0e50  CALLF 0x01f8:0048
  00c9:0e55  LES BX,[0x0]
  00c9:0e59  PUSH ES
  00c9:0e5a  PUSH BX
  00c9:0e5b  LES BX,[BP + 0x4]
  00c9:0e5e  LES BX,ES:[BX + 0x17]
  00c9:0e62  PUSH ES
  00c9:0e63  PUSH BX
  00c9:0e64  LES BX,[BP + 0x4]
  00c9:0e67  PUSH word ptr ES:[BX + 0x1b]
  00c9:0e6b  CALLF 0x00bd:0d27
  00c9:0e70  MOV [0xa4],AX
  00c9:0e73  CMP AX,-0x1
  00c9:0e76  JLE 0x00c9:0e20
  00c9:0e78  LES BX,[0x0]
  00c9:0e7c  PUSH ES
  00c9:0e7d  PUSH BX
  00c9:0e7e  LES BX,[BP + 0x4]
  00c9:0e81  LES BX,ES:[BX + 0x17]
  00c9:0e85  PUSH ES
  00c9:0e86  PUSH BX
  00c9:0e87  LES BX,[BP + 0x4]
  00c9:0e8a  PUSH word ptr ES:[BX + 0x1b]
  00c9:0e8e  JMP 0x00c9:0f06
  00c9:0e90  LES BX,[0x0]
  00c9:0e94  PUSH word ptr ES:[BX + 0x14]
  00c9:0e98  MOV AL,0x1
  00c9:0e9a  PUSH AX
  00c9:0e9b  CALLF 0x01f8:0048
  00c9:0ea0  LES BX,[0x8]
  00c9:0ea4  PUSH word ptr ES:[BX]
  00c9:0ea7  PUSH word ptr ES:[BX + 0x2]
  00c9:0eab  MOV AL,0x1
  00c9:0ead  PUSH AX
  00c9:0eae  MOV AX,0x0
  00c9:0eb1  PUSH AX
  00c9:0eb2  LEA AX,[BX + 0x4]
  00c9:0eb5  PUSH ES
  00c9:0eb6  PUSH AX
  00c9:0eb7  CALLF 0x01f8:0009
  00c9:0ebc  LES BX,[0x0]
  00c9:0ec0  PUSH ES
  00c9:0ec1  PUSH BX
  00c9:0ec2  CALLF 0x00cf:0766
  00c9:0ec7  LES BX,[0x0]
  00c9:0ecb  PUSH word ptr ES:[BX + 0x14]
  00c9:0ecf  MOV AL,0x0
  00c9:0ed1  PUSH AX
  00c9:0ed2  CALLF 0x01f8:0048
  00c9:0ed7  LES AX,[0x0]
  00c9:0edb  PUSH ES
  00c9:0edc  PUSH AX
  00c9:0edd  MOV BX,AX
  00c9:0edf  LEA AX,[BX + 0x22]
  00c9:0ee2  PUSH ES
  00c9:0ee3  PUSH AX
  00c9:0ee4  MOV AX,0x1
  00c9:0ee7  PUSH AX
  00c9:0ee8  CALLF 0x00bd:0d27
  00c9:0eed  MOV [0xa4],AX
  00c9:0ef0  CMP AX,-0x1
  00c9:0ef3  JLE 0x00c9:0f16
  00c9:0ef5  LES AX,[0x0]
  00c9:0ef9  PUSH ES
  00c9:0efa  PUSH AX
  00c9:0efb  MOV BX,AX
  00c9:0efd  LEA AX,[BX + 0x22]
  00c9:0f00  PUSH ES
  00c9:0f01  PUSH AX
  00c9:0f02  MOV AX,0x1
  00c9:0f05  PUSH AX
  00c9:0f06  CALLF 0x00bd:0768
  00c9:0f0b  MOV [0xa4],AX
  00c9:0f0e  CMP AX,-0x1
  00c9:0f11  JLE 0x00c9:0f16
  00c9:0f13  MOV AX,0x2
  00c9:0f16  POP BP
  00c9:0f17  RET 0x4

FUN_00c9_0f1a:
  00c9:0f1a  PUSH BP
  00c9:0f1b  MOV BP,SP
  00c9:0f1d  LES BX,[BP + 0x4]
  00c9:0f20  CMP byte ptr ES:[BX + 0x16],0xff
  00c9:0f25  JNZ 0x00c9:0f36
  00c9:0f27  LES BX,[BP + 0x8]
  00c9:0f2a  CMP byte ptr ES:[BX + 0x1c],0x4
  00c9:0f2f  JZ 0x00c9:0f36
  00c9:0f31  CALLF 0x01fa:0000
  00c9:0f36  LES BX,[BP + 0x4]
  00c9:0f39  CMP word ptr ES:[BX + 0x6],0x0
  00c9:0f3e  JNZ 0x00c9:0f4a
  00c9:0f40  CMP word ptr ES:[BX + 0x8],0x0
  00c9:0f45  JNZ 0x00c9:0f4a
  00c9:0f47  JMP 0x00c9:1225
  00c9:0f4a  LES BX,[0x8]
  00c9:0f4e  MOV CX,word ptr ES:[BX]
  00c9:0f51  MOV AX,word ptr ES:[BX + 0xb]
  00c9:0f55  SUB AX,CX
  00c9:0f57  LES SI,[0x0]
  00c9:0f5b  MOV DX,word ptr ES:[SI + 0x18]
  00c9:0f5f  PUSH DX
  00c9:0f60  MUL DX
  00c9:0f62  MOV DX,word ptr ES:[SI + 0x22]
  00c9:0f66  ADD AX,DX
  00c9:0f68  MOV [0xb2],AX
  00c9:0f6b  LES BX,[BP + 0x4]
  00c9:0f6e  ADD AX,word ptr ES:[BX + 0x6]
  00c9:0f72  MOV [0xb6],AX
  00c9:0f75  LES SI,[0x8]
  00c9:0f79  MOV BX,word ptr ES:[SI + 0x2]
  00c9:0f7d  MOV AX,word ptr ES:[SI + 0xd]
  00c9:0f81  SUB AX,BX
  00c9:0f83  POP SI
  00c9:0f84  PUSH DX
  00c9:0f85  MUL SI
  00c9:0f87  LES DI,[0x0]
  00c9:0f8b  MOV DX,word ptr ES:[DI + 0x24]
  00c9:0f8f  ADD AX,DX
  00c9:0f91  MOV [0xb4],AX
  00c9:0f94  LES DI,[BP + 0x4]
  00c9:0f97  ADD AX,word ptr ES:[DI + 0x8]
  00c9:0f9b  MOV [0xb8],AX
  00c9:0f9e  MOV AX,word ptr ES:[DI + 0xa]
  00c9:0fa2  POP DI
  00c9:0fa3  SUB AX,DI
  00c9:0fa5  PUSH DX
  00c9:0fa6  XOR DX,DX
  00c9:0fa8  DIV SI
  00c9:0faa  ADD AX,CX
  00c9:0fac  MOV [0xa6],AX
  00c9:0faf  LES DI,[BP + 0x4]
  00c9:0fb2  MOV AX,word ptr ES:[DI + 0xc]
  00c9:0fb6  POP CX
  00c9:0fb7  SUB AX,CX
  00c9:0fb9  XOR DX,DX
  00c9:0fbb  DIV SI
  00c9:0fbd  ADD AX,BX
  00c9:0fbf  LES BX,[0x4]
  00c9:0fc3  ADD AX,word ptr ES:[BX + 0xb]
  00c9:0fc7  DEC AX
  00c9:0fc8  MOV [0xa8],AX
  00c9:0fcb  MOV AX,0xa6
  00c9:0fce  PUSH DS
  00c9:0fcf  PUSH AX
  00c9:0fd0  CALL 0x00c9:0002
  00c9:0fd3  MOV [0xaa],AX
  00c9:0fd6  MOV AX,0xa8
  00c9:0fd9  PUSH DS
  00c9:0fda  PUSH AX
  00c9:0fdb  CALL 0x00c9:0085
  00c9:0fde  MOV [0xac],AX
  00c9:0fe1  MOV CX,0xfef1
  00c9:0fe4  CMP word ptr [0xaa],CX
  00c9:0fe8  JZ 0x00c9:0fee
  00c9:0fea  CMP AX,CX
  00c9:0fec  JNZ 0x00c9:0ffd
  00c9:0fee  LES BX,[BP + 0x4]
  00c9:0ff1  PUSH ES
  00c9:0ff2  PUSH BX
  00c9:0ff3  CALL 0x00c9:0c43
  00c9:0ff6  MOV byte ptr [0x123],0xff
  00c9:0ffb  JMP 0x00c9:1002
  00c9:0ffd  MOV byte ptr [0x123],0x0
  00c9:1002  LES BX,[0x4]
  00c9:1006  MOV AX,word ptr ES:[BX + 0x21]
  00c9:100a  MOV [0xba],AX
  00c9:100d  MOV CX,word ptr ES:[BX + 0x23]
  00c9:1011  MOV word ptr [0xbc],CX
  00c9:1015  LES SI,[BP + 0x4]
  00c9:1018  MOV AX,word ptr ES:[SI + 0xa]
  00c9:101c  LES BX,[0x0]
  00c9:1020  MOV DX,word ptr ES:[BX + 0x22]
  00c9:1024  SUB AX,DX
  00c9:1026  MOV SI,word ptr ES:[BX + 0x18]
  00c9:102a  XOR DX,DX
  00c9:102c  DIV SI
  00c9:102e  LES DI,[0x8]
  00c9:1032  ADD AX,word ptr ES:[DI]
  00c9:1035  LES BX,[0x4]
  00c9:1039  MOV word ptr ES:[BX + 0x21],AX
  00c9:103d  LES DI,[BP + 0x4]
  00c9:1040  MOV AX,word ptr ES:[DI + 0xc]
  00c9:1044  LES BX,[0x0]
  00c9:1048  SUB AX,word ptr ES:[BX + 0x24]
  00c9:104c  XOR DX,DX
  00c9:104e  DIV SI
  00c9:1050  LES DI,[0x4]
  00c9:1054  MOV DX,word ptr ES:[DI + 0xb]
  00c9:1058  ADD AX,DX
  00c9:105a  DEC AX
  00c9:105b  LES BX,[0x8]
  00c9:105f  ADD AX,word ptr ES:[BX + 0x2]
  00c9:1063  LES DI,[0x4]
  00c9:1067  MOV word ptr ES:[DI + 0x23],AX
  00c9:106b  LES BX,[0x8]
  00c9:106f  TEST byte ptr ES:[BX + 0x15],0x2
  00c9:1074  JNZ 0x00c9:1079
  00c9:1076  JMP 0x00c9:11e0
  00c9:1079  MOV AX,word ptr ES:[BX + 0xb]
  00c9:107d  MOV DI,word ptr [0xba]
  00c9:1081  CMP AX,DI
  00c9:1083  JNC 0x00c9:1088
  00c9:1085  JMP 0x00c9:11e0
  00c9:1088  LES BX,[0x4]
  00c9:108c  ADD DI,word ptr ES:[BX + 0x9]
  00c9:1090  CMP DI,AX
  00c9:1092  JA 0x00c9:1097
  00c9:1094  JMP 0x00c9:11e0
  00c9:1097  LES DI,[0x8]
  00c9:109b  MOV AX,word ptr ES:[DI + 0xd]
  00c9:109f  CMP AX,CX
  00c9:10a1  JBE 0x00c9:10a6
  00c9:10a3  JMP 0x00c9:11e0
  00c9:10a6  SUB CX,DX
  00c9:10a8  CMP CX,AX
  00c9:10aa  JC 0x00c9:10af
  00c9:10ac  JMP 0x00c9:11e0
  00c9:10af  MOV byte ptr [0x124],0x0
  00c9:10b4  MOV AL,[0x123]
  00c9:10b7  RCR AL,0x1
  00c9:10b9  JNC 0x00c9:1115
  00c9:10bb  LES BX,[BP + 0x8]
  00c9:10be  CMP byte ptr ES:[BX + 0x1c],0x3
  00c9:10c3  JNZ 0x00c9:1115
  00c9:10c5  MOV AX,[0xb6]
  00c9:10c8  LES BX,[0x0]
  00c9:10cc  SUB AX,word ptr ES:[BX + 0x22]
  00c9:10d0  XOR DX,DX
  00c9:10d2  DIV SI
  00c9:10d4  MOV [0xae],AX
  00c9:10d7  LES BX,[0x8]
  00c9:10db  MOV CX,word ptr ES:[BX + 0x4]
  00c9:10df  CMP AX,CX
  00c9:10e1  JC 0x00c9:10e8
  00c9:10e3  DEC CX
  00c9:10e4  MOV word ptr [0xae],CX
  00c9:10e8  LES BX,[0x8]
  00c9:10ec  MOV AX,word ptr ES:[BX]
  00c9:10ef  ADD word ptr [0xae],AX
  00c9:10f3  MOV AX,[0xb8]
  00c9:10f6  LES SI,[0x0]
  00c9:10fa  SUB AX,word ptr ES:[SI + 0x24]
  00c9:10fe  XOR DX,DX
  00c9:1100  DIV word ptr ES:[SI + 0x18]
  00c9:1104  MOV [0xb0],AX
  00c9:1107  LES BX,[0x8]
  00c9:110b  MOV CX,word ptr ES:[BX + 0x6]
  00c9:110f  CMP AX,CX
  00c9:1111  JNC 0x00c9:1176
  00c9:1113  JMP 0x00c9:117b
  00c9:1115  MOV AL,[0x123]
  00c9:1118  RCR AL,0x1
  00c9:111a  JNC 0x00c9:1189
  00c9:111c  LES BX,[BP + 0x8]
  00c9:111f  CMP byte ptr ES:[BX + 0x1c],0x4
  00c9:1124  JNZ 0x00c9:1189
  00c9:1126  MOV AX,[0xb2]
  00c9:1129  LES BX,[0x0]
  00c9:112d  SUB AX,word ptr ES:[BX + 0x22]
  00c9:1131  XOR DX,DX
  00c9:1133  DIV word ptr ES:[BX + 0x18]
  00c9:1137  MOV [0xae],AX
  00c9:113a  LES BX,[0x8]
  00c9:113e  MOV CX,word ptr ES:[BX + 0x4]
  00c9:1142  CMP AX,CX
  00c9:1144  JC 0x00c9:114b
  00c9:1146  DEC CX
  00c9:1147  MOV word ptr [0xae],CX
  00c9:114b  LES BX,[0x8]
  00c9:114f  MOV AX,word ptr ES:[BX]
  00c9:1152  ADD word ptr [0xae],AX
  00c9:1156  MOV AX,[0xb4]
  00c9:1159  LES SI,[0x0]
  00c9:115d  SUB AX,word ptr ES:[SI + 0x24]
  00c9:1161  XOR DX,DX
  00c9:1163  DIV word ptr ES:[SI + 0x18]
  00c9:1167  MOV [0xb0],AX
  00c9:116a  LES BX,[0x8]
  00c9:116e  MOV CX,word ptr ES:[BX + 0x6]
  00c9:1172  CMP AX,CX
  00c9:1174  JC 0x00c9:117b
  00c9:1176  DEC CX
  00c9:1177  MOV word ptr [0xb0],CX
  00c9:117b  LES BX,[0x8]
  00c9:117f  MOV AX,word ptr ES:[BX + 0x2]
  00c9:1183  ADD word ptr [0xb0],AX
  00c9:1187  JMP 0x00c9:11c1
  00c9:1189  LES BX,[BP + 0x8]
  00c9:118c  CMP byte ptr ES:[BX + 0x1c],0x4
  00c9:1191  JZ 0x00c9:11c6
  00c9:1193  LES BX,[0x4]
  00c9:1197  MOV AX,word ptr ES:[BX + 0x21]
  00c9:119b  SUB AX,word ptr [0xba]
  00c9:119f  LES SI,[0x8]
  00c9:11a3  ADD AX,word ptr ES:[SI + 0xb]
  00c9:11a7  MOV [0xae],AX
  00c9:11aa  LES BX,[0x4]
  00c9:11ae  MOV AX,word ptr ES:[BX + 0x23]
  00c9:11b2  SUB AX,word ptr [0xbc]
  00c9:11b6  LES BX,[0x8]
  00c9:11ba  ADD AX,word ptr ES:[BX + 0xd]
  00c9:11be  MOV [0xb0],AX
  00c9:11c1  MOV byte ptr [0x124],0xff
  00c9:11c6  CMP byte ptr [0x124],0xff
  00c9:11cb  JNZ 0x00c9:11e0
  00c9:11cd  LES BX,[0x8]
  00c9:11d1  PUSH ES
  00c9:11d2  PUSH BX
  00c9:11d3  PUSH word ptr [0xae]
  00c9:11d7  PUSH word ptr [0xb0]
  00c9:11db  CALLF 0x01f8:0051
  00c9:11e0  CMP byte ptr [0x123],0xff
  00c9:11e5  JNZ 0x00c9:1219
  00c9:11e7  LES BX,[BP + 0x8]
  00c9:11ea  PUSH word ptr ES:[BX + 0x1a]
  00c9:11ee  CALLF 0x01f8:005a
  00c9:11f3  LES BX,[0x8]
  00c9:11f7  PUSH ES
  00c9:11f8  PUSH BX
  00c9:11f9  CALLF 0x01f8:001b
  00c9:11fe  LES BX,[BP + 0x4]
  00c9:1201  PUSH ES
  00c9:1202  PUSH BX
  00c9:1203  CALL 0x00c9:0dcd
  00c9:1206  MOV [0xbe],AX
  00c9:1209  LES BX,[0x8]
  00c9:120d  PUSH ES
  00c9:120e  PUSH BX
  00c9:120f  CALLF 0x01f8:0024
  00c9:1214  MOV AX,[0xbe]
  00c9:1217  JMP 0x00c9:1228
  00c9:1219  LES BX,[BP + 0x8]
  00c9:121c  PUSH word ptr ES:[BX + 0x1a]
  00c9:1220  CALLF 0x01f8:005a
  00c9:1225  MOV AX,0x2
  00c9:1228  POP BP
  00c9:1229  RET 0x8

DSHPAN_16_MAY_84_122c:
  00c9:122c  PUSH DS
  00c9:122d  MOV DS,word ptr CS:[0x0]
  00c9:1232  PUSH BP
  00c9:1233  MOV BP,SP
  00c9:1235  CALLF 0x00cd:0868
  00c9:123a  MOV word ptr [0x0],BX
  00c9:123e  MOV word ptr [0x2],ES
  00c9:1242  MOV AL,byte ptr ES:[BX + 0x14]
  00c9:1246  LES SI,[BP + 0x8]
  00c9:1249  CMP AL,byte ptr ES:[SI + 0x1a]
  00c9:124d  JNZ 0x00c9:125f
  00c9:124f  PUSH ES
  00c9:1250  LES BX,[0x0]
  00c9:1254  MOV AL,byte ptr ES:[BX + 0x15]
  00c9:1258  POP ES
  00c9:1259  CMP AL,byte ptr ES:[SI + 0x1b]
  00c9:125d  JZ 0x00c9:126c
  00c9:125f  LES BX,[BP + 0x8]
  00c9:1262  PUSH ES
  00c9:1263  PUSH BX
  00c9:1264  CALLF 0x01f8:002d
  00c9:1269  JMP 0x00c9:1308
  00c9:126c  LES BX,[0x0]
  00c9:1270  LES AX,ES:[BX]
  00c9:1273  MOV [0x4],AX
  00c9:1276  MOV word ptr [0x6],ES
  00c9:127a  LES BX,[0x0]
  00c9:127e  LES AX,ES:[BX + 0x10]
  00c9:1282  MOV [0x8],AX
  00c9:1285  MOV word ptr [0xa],ES
  00c9:1289  LES BX,[0x4]
  00c9:128d  TEST byte ptr ES:[BX + 0xd],0x20
  00c9:1292  JNZ 0x00c9:12ad
  00c9:1294  LES BX,[0x0]
  00c9:1298  LES BX,ES:[BX + 0x89]
  00c9:129d  PUSH ES
  00c9:129e  PUSH BX
  00c9:129f  MOV AX,0xfeef
  00c9:12a2  PUSH AX
  00c9:12a3  CALLF 0x00c5:0615
  00c9:12a8  MOV AX,0xfeef
  00c9:12ab  JMP 0x00c9:1312
  00c9:12ad  MOV AX,0xd0
  00c9:12b0  PUSH DS
  00c9:12b1  PUSH AX
  00c9:12b2  CALL 0x00c9:010a
  00c9:12b5  LES BX,[BP + 0x8]
  00c9:12b8  PUSH ES
  00c9:12b9  PUSH BX
  00c9:12ba  MOV AX,0xd0
  00c9:12bd  PUSH DS
  00c9:12be  PUSH AX
  00c9:12bf  CALL 0x00c9:016d
  00c9:12c2  MOV [0xee],AX
  00c9:12c5  CMP AX,0x2
  00c9:12c8  JL 0x00c9:12f2
  00c9:12ca  LES BX,[BP + 0x8]
  00c9:12cd  PUSH ES
  00c9:12ce  PUSH BX
  00c9:12cf  MOV AX,0xd0
  00c9:12d2  PUSH DS
  00c9:12d3  PUSH AX
  00c9:12d4  CALL 0x00c9:0f1a
  00c9:12d7  MOV [0xee],AX
  00c9:12da  CMP AX,-0x1
  00c9:12dd  JG 0x00c9:1305
  00c9:12df  LES BX,[0x0]
  00c9:12e3  LES BX,ES:[BX + 0x89]
  00c9:12e8  PUSH ES
  00c9:12e9  PUSH BX
  00c9:12ea  PUSH AX
  00c9:12eb  CALLF 0x00c5:0615
  00c9:12f0  JMP 0x00c9:1305
  00c9:12f2  CMP word ptr [0xee],0xfef3
  00c9:12f8  JNZ 0x00c9:1305
  00c9:12fa  CALLF 0x01fa:0000
  00c9:12ff  MOV word ptr [0xee],0x2
  00c9:1305  MOV AX,[0xee]
  00c9:1308  LES BX,[BP + 0x8]
  00c9:130b  MOV word ptr ES:[BX + 0x18],AX
  00c9:130f  MOV AX,0x2
  00c9:1312  POP BP
  00c9:1313  POP DS
  00c9:1314  RETF 0x4
