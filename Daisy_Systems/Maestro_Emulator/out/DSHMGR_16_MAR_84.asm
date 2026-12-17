
FUN_00bb_019a:
  00bb:019a  PUSH BP
  00bb:019b  MOV BP,SP
  00bb:019d  PUSH CX
  00bb:019e  PUSH CX
  00bb:019f  LES BX,[BP + 0x6]
  00bb:01a2  CMP word ptr ES:[BX + 0x1f],0x3fff
  00bb:01a8  JBE 0x00bb:01b1
  00bb:01aa  MOV word ptr [BP + -0x2],0xfefe
  00bb:01af  JMP 0x00bb:01c0
  00bb:01b1  LES BX,[BP + 0x6]
  00bb:01b4  CMP word ptr ES:[BX + 0x1f],0x0
  00bb:01b9  JNZ 0x00bb:01c2
  00bb:01bb  MOV word ptr [BP + -0x2],0x2
  00bb:01c0  JMP 0x00bb:0239
  00bb:01c2  MOV AL,byte ptr [BP + 0x4]
  00bb:01c5  RCR AL,0x1
  00bb:01c7  JNC 0x00bb:01d4
  00bb:01c9  LES BX,[BP + 0x6]
  00bb:01cc  MOV AL,byte ptr ES:[BX + 0x1c]
  00bb:01d0  OR AL,0x1
  00bb:01d2  JMP 0x00bb:01db
  00bb:01d4  LES BX,[BP + 0x6]
  00bb:01d7  MOV AL,byte ptr ES:[BX + 0x1c]
  00bb:01db  MOV byte ptr [BP + -0x3],AL
  00bb:01de  CALLF 0x00cd:0878
  00bb:01e3  LES BX,[BP + 0x6]
  00bb:01e6  CMP byte ptr ES:[BX + 0x1c],0x0
  00bb:01eb  JNZ 0x00bb:0210
  00bb:01ed  LES BX,[BP + 0xa]
  00bb:01f0  PUSH ES
  00bb:01f1  PUSH BX
  00bb:01f2  LES BX,[BP + 0x6]
  00bb:01f5  PUSH word ptr ES:[BX + 0x1f]
  00bb:01f9  LES BX,ES:[BX + 0x21]
  00bb:01fd  PUSH ES
  00bb:01fe  PUSH BX
  00bb:01ff  LES BX,[BP + 0x6]
  00bb:0202  PUSH word ptr ES:[BX + 0x1d]
  00bb:0206  PUSH word ptr [BP + -0x3]
  00bb:0209  CALLF 0x00bd:0bfd
  00bb:020e  JMP 0x00bb:0231
  00bb:0210  LES BX,[BP + 0xa]
  00bb:0213  PUSH ES
  00bb:0214  PUSH BX
  00bb:0215  LES BX,[BP + 0x6]
  00bb:0218  PUSH word ptr ES:[BX + 0x1f]
  00bb:021c  LES BX,ES:[BX + 0x21]
  00bb:0220  PUSH ES
  00bb:0221  PUSH BX
  00bb:0222  LES BX,[BP + 0x6]
  00bb:0225  PUSH word ptr ES:[BX + 0x1d]
  00bb:0229  PUSH word ptr [BP + -0x3]
  00bb:022c  CALLF 0x00bd:0630
  00bb:0231  MOV word ptr [BP + -0x2],AX
  00bb:0234  CALLF 0x00cd:088f
  00bb:0239  MOV AX,word ptr [BP + -0x2]
  00bb:023c  CMP AX,-0x1
  00bb:023f  JG 0x00bb:0251
  00bb:0241  LES BX,[BP + 0xa]
  00bb:0244  LES BX,ES:[BX + 0x89]
  00bb:0249  PUSH ES
  00bb:024a  PUSH BX
  00bb:024b  PUSH AX
  00bb:024c  CALLF 0x00c5:0615
  00bb:0251  MOV AX,word ptr [BP + -0x2]
  00bb:0254  LES BX,[BP + 0x6]
  00bb:0257  MOV word ptr ES:[BX + 0x18],AX
  00bb:025b  MOV SP,BP
  00bb:025d  POP BP
  00bb:025e  RET 0xa

FUN_00bb_02aa:
  00bb:02aa  PUSH BP
  00bb:02ab  MOV BP,SP
  00bb:02ad  PUSH CX
  00bb:02ae  PUSH CX
  00bb:02af  CALLF 0x00cd:0878
  00bb:02b4  LES BX,[BP + 0x6]
  00bb:02b7  CMP word ptr ES:[BX + 0x1f],-0x1
  00bb:02bc  JNZ 0x00bb:02db
  00bb:02be  MOV AX,word ptr ES:[BX + 0x23]
  00bb:02c2  OR AX,word ptr ES:[BX + 0x21]
  00bb:02c6  JNZ 0x00bb:02db
  00bb:02c8  TEST byte ptr ES:[BX + 0x1c],0x80
  00bb:02cd  JZ 0x00bb:02db
  00bb:02cf  LES BX,[BP + 0xa]
  00bb:02d2  PUSH ES
  00bb:02d3  PUSH BX
  00bb:02d4  CALLF 0x00bd:094d
  00bb:02d9  JMP 0x00bb:0345
  00bb:02db  LES BX,[BP + 0x6]
  00bb:02de  CMP word ptr ES:[BX + 0x1f],0x3fff
  00bb:02e4  JBE 0x00bb:02ed
  00bb:02e6  MOV word ptr [BP + -0x2],0xfefe
  00bb:02eb  JMP 0x00bb:036b
  00bb:02ed  LES BX,[BP + 0x6]
  00bb:02f0  CMP word ptr ES:[BX + 0x1f],0x0
  00bb:02f5  JNZ 0x00bb:02fe
  00bb:02f7  MOV word ptr [BP + -0x2],0x2
  00bb:02fc  JMP 0x00bb:036b
  00bb:02fe  MOV AL,byte ptr [BP + 0x4]
  00bb:0301  RCR AL,0x1
  00bb:0303  JNC 0x00bb:0310
  00bb:0305  LES BX,[BP + 0x6]
  00bb:0308  MOV AL,byte ptr ES:[BX + 0x1c]
  00bb:030c  OR AL,0x1
  00bb:030e  JMP 0x00bb:0317
  00bb:0310  LES BX,[BP + 0x6]
  00bb:0313  MOV AL,byte ptr ES:[BX + 0x1c]
  00bb:0317  MOV byte ptr [BP + -0x3],AL
  00bb:031a  LES BX,[BP + 0x6]
  00bb:031d  CMP byte ptr ES:[BX + 0x1c],0x0
  00bb:0322  JNZ 0x00bb:0347
  00bb:0324  LES BX,[BP + 0xa]
  00bb:0327  PUSH ES
  00bb:0328  PUSH BX
  00bb:0329  LES BX,[BP + 0x6]
  00bb:032c  PUSH word ptr ES:[BX + 0x1f]
  00bb:0330  LES BX,ES:[BX + 0x21]
  00bb:0334  PUSH ES
  00bb:0335  PUSH BX
  00bb:0336  LES BX,[BP + 0x6]
  00bb:0339  PUSH word ptr ES:[BX + 0x1d]
  00bb:033d  PUSH word ptr [BP + -0x3]
  00bb:0340  CALLF 0x00bd:0b2c
  00bb:0345  JMP 0x00bb:0368
  00bb:0347  LES BX,[BP + 0xa]
  00bb:034a  PUSH ES
  00bb:034b  PUSH BX
  00bb:034c  LES BX,[BP + 0x6]
  00bb:034f  PUSH word ptr ES:[BX + 0x1f]
  00bb:0353  LES BX,ES:[BX + 0x21]
  00bb:0357  PUSH ES
  00bb:0358  PUSH BX
  00bb:0359  LES BX,[BP + 0x6]
  00bb:035c  PUSH word ptr ES:[BX + 0x1d]
  00bb:0360  PUSH word ptr [BP + -0x3]
  00bb:0363  CALLF 0x00bd:04df
  00bb:0368  MOV word ptr [BP + -0x2],AX
  00bb:036b  CALLF 0x00cd:088f
  00bb:0370  MOV AX,word ptr [BP + -0x2]
  00bb:0373  CMP AX,-0x1
  00bb:0376  JG 0x00bb:0388
  00bb:0378  LES BX,[BP + 0xa]
  00bb:037b  LES BX,ES:[BX + 0x89]
  00bb:0380  PUSH ES
  00bb:0381  PUSH BX
  00bb:0382  PUSH AX
  00bb:0383  CALLF 0x00c5:0615
  00bb:0388  MOV AX,word ptr [BP + -0x2]
  00bb:038b  LES BX,[BP + 0x6]
  00bb:038e  MOV word ptr ES:[BX + 0x18],AX
  00bb:0392  MOV SP,BP
  00bb:0394  POP BP
  00bb:0395  RET 0xa
