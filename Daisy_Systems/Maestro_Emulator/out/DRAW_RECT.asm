
DRAW_RECT_0000:
  00d5:0000  PUSH DS
  00d5:0001  MOV AX,0xd4
  00d5:0004  MOV AX,DS
  00d5:0006  PUSH BP
  00d5:0007  MOV BP,SP
  00d5:0009  MOV AL,byte ptr [BP + 0x16]
  00d5:000c  AND AL,0xf
  00d5:000e  CMP AL,0x2
  00d5:0010  JA 0x00d5:002b
  00d5:0012  XOR AH,AH
  00d5:0014  MOV DX,AX
  00d5:0016  MOV AL,byte ptr [BP + 0x16]
  00d5:0019  AND AL,0xf0
  00d5:001b  MOV CL,0x4
  00d5:001d  SHR AL,CL
  00d5:001f  MOV CX,DX
  00d5:0021  CMP AL,0x1
  00d5:0023  JA 0x00d5:002b
  00d5:0025  CMP AL,0x1
  00d5:0027  JNZ 0x00d5:002e
  00d5:0029  JCXZ 0x00d5:002e
  00d5:002b  JMP 0x00d5:0128
  00d5:002e  CALL 0x00d5:0190
  00d5:0031  CLD
  00d5:0032  PUSH ES
  00d5:0033  PUSH word ptr [0x77]
  00d5:0037  TEST byte ptr [BP + 0x12],0x8
  00d5:003b  JZ 0x00d5:005c
  00d5:003d  TEST byte ptr [BP + 0x12],0x1
  00d5:0041  JZ 0x00d5:0047
  00d5:0043  MOV AX,word ptr [SI + 0x8]
  00d5:0046  STOSW ES:DI
  00d5:0047  MOV CX,word ptr [0x79]
  00d5:004b  JCXZ 0x00d5:0052
  00d5:004d  MOV AX,word ptr [SI + 0x2]
  00d5:0050  STOSW.REP ES:DI
  00d5:0052  TEST byte ptr [BP + 0x12],0x2
  00d5:0056  JZ 0x00d5:005c
  00d5:0058  MOV AX,word ptr [SI + 0xe]
  00d5:005b  STOSW ES:DI
  00d5:005c  TEST byte ptr [BP + 0x12],0x2
  00d5:0060  JZ 0x00d5:009d
  00d5:0062  MOV CX,word ptr [0x7b]
  00d5:0066  JCXZ 0x00d5:009d
  00d5:0068  PUSH CX
  00d5:0069  MOV DI,word ptr [0x77]
  00d5:006d  MOV CL,0x8
  00d5:006f  SHL DI,CL
  00d5:0071  OR DI,word ptr [BP + 0xc]
  00d5:0074  SHL DI,0x1
  00d5:0076  MOV AX,word ptr [SI + 0x6]
  00d5:0079  POP CX
  00d5:007a  CMP byte ptr [0x76],0xff
  00d5:007f  JNZ 0x00d5:0090
  00d5:0081  CMP word ptr [0x77],0x80
  00d5:0087  JC 0x00d5:0090
  00d5:0089  PUSH AX
  00d5:008a  MOV AX,[0x7f]
  00d5:008d  MOV AX,ES
  00d5:008f  POP AX
  00d5:0090  MOV word ptr ES:[DI],AX
  00d5:0093  ADD DI,0x200
  00d5:0097  INC word ptr [0x77]
  00d5:009b  LOOP 0x00d5:007a
  00d5:009d  POP word ptr [0x77]
  00d5:00a1  POP ES
  00d5:00a2  TEST byte ptr [BP + 0x12],0x1
  00d5:00a6  JZ 0x00d5:00e3
  00d5:00a8  MOV CX,word ptr [0x7b]
  00d5:00ac  JCXZ 0x00d5:00e3
  00d5:00ae  PUSH CX
  00d5:00af  MOV AX,word ptr [SI + 0x4]
  00d5:00b2  MOV DI,word ptr [0x77]
  00d5:00b6  MOV CL,0x8
  00d5:00b8  SHL DI,CL
  00d5:00ba  OR DI,word ptr [BP + 0x10]
  00d5:00bd  SHL DI,0x1
  00d5:00bf  POP CX
  00d5:00c0  CMP byte ptr [0x76],0xff
  00d5:00c5  JNZ 0x00d5:00d6
  00d5:00c7  CMP word ptr [0x77],0x80
  00d5:00cd  JC 0x00d5:00d6
  00d5:00cf  PUSH AX
  00d5:00d0  MOV AX,[0x7f]
  00d5:00d3  MOV AX,ES
  00d5:00d5  POP AX
  00d5:00d6  MOV word ptr ES:[DI],AX
  00d5:00d9  ADD DI,0x200
  00d5:00dd  INC word ptr [0x77]
  00d5:00e1  LOOP 0x00d5:00c0
  00d5:00e3  TEST byte ptr [BP + 0x12],0x4
  00d5:00e7  JZ 0x00d5:0128
  00d5:00e9  MOV DI,word ptr [BP + 0xa]
  00d5:00ec  MOV CL,0x8
  00d5:00ee  SHL DI,CL
  00d5:00f0  OR DI,word ptr [BP + 0x10]
  00d5:00f3  SHL DI,0x1
  00d5:00f5  CMP byte ptr [0x76],0xff
  00d5:00fa  JNZ 0x00d5:010a
  00d5:00fc  CMP word ptr [BP + 0xa],0x80
  00d5:0101  JC 0x00d5:010a
  00d5:0103  PUSH AX
  00d5:0104  MOV AX,[0x7f]
  00d5:0107  MOV AX,ES
  00d5:0109  POP AX
  00d5:010a  TEST byte ptr [BP + 0x12],0x1
  00d5:010e  JZ 0x00d5:0114
  00d5:0110  MOV AX,word ptr [SI + 0xa]
  00d5:0113  STOSW ES:DI
  00d5:0114  MOV CX,word ptr [0x79]
  00d5:0118  JCXZ 0x00d5:011e
  00d5:011a  MOV AX,word ptr [SI]
  00d5:011c  STOSW.REP ES:DI
  00d5:011e  TEST byte ptr [BP + 0x12],0x2
  00d5:0122  JZ 0x00d5:0128
  00d5:0124  MOV AX,word ptr [SI + 0xc]
  00d5:0127  STOSW ES:DI
  00d5:0128  POP BP
  00d5:0129  POP DS
  00d5:012a  RETF 0x10

FUN_00d5_012d:
  00d5:012d  MOV AX,0x7a
  00d5:0130  MOV AX,ES
  00d5:0132  MOV BX,0x10
  00d5:0135  LES BX,ES:[BX]
  00d5:0138  MOV CL,0x6
  00d5:013a  MOV AL,byte ptr [BP + 0x8]
  00d5:013d  MUL CL
  00d5:013f  ADD BX,AX
  00d5:0141  LES BX,ES:[BX + 0x2]
  00d5:0145  MOV DI,0x60
  00d5:0148  MOV CX,0x8
  00d5:014b  PUSH SI
  00d5:014c  MOV SI,word ptr [SI]
  00d5:014e  SHL SI,0x1
  00d5:0150  MOV AX,word ptr ES:[BX + SI + 0xf]
  00d5:0154  ADD AX,word ptr ES:[BX + 0xa]
  00d5:0158  PUSH CX
  00d5:0159  MOV CX,word ptr [BP + 0x14]
  00d5:015c  AND CX,0xe000
  00d5:0160  OR AX,CX
  00d5:0162  POP CX
  00d5:0163  MOV word ptr [DI],AX
  00d5:0165  POP SI
  00d5:0166  ADD DI,0x2
  00d5:0169  ADD SI,0x2
  00d5:016c  LOOP 0x00d5:014b
  00d5:016e  RET

FUN_00d5_016f:
  00d5:016f  MOV AX,0x7a
  00d5:0172  MOV AX,ES
  00d5:0174  MOV BX,0x8
  00d5:0177  LES BX,ES:[BX]
  00d5:017a  MOV AX,ES
  00d5:017c  MOV [0x7d],AX
  00d5:017f  MOV AX,0x7a
  00d5:0182  MOV AX,ES
  00d5:0184  MOV BX,0xc
  00d5:0187  LES BX,ES:[BX]
  00d5:018a  MOV AX,ES
  00d5:018c  MOV [0x7f],AX
  00d5:018f  RET

FUN_00d5_0190:
  00d5:0190  MOV DL,0x2
  00d5:0192  INC DL
  00d5:0194  MUL DL
  00d5:0196  ADD AX,CX
  00d5:0198  MOV SI,AX
  00d5:019a  SHL SI,0x1
  00d5:019c  MOV AL,byte ptr [BP + 0x8]
  00d5:019f  CMP AL,0x4
  00d5:01a1  JZ 0x00d5:01a8
  00d5:01a3  MOV SI,word ptr [SI + 0x8]
  00d5:01a6  JMP 0x00d5:01aa
  00d5:01a8  MOV SI,word ptr [SI]
  00d5:01aa  CALL 0x00d5:012d
  00d5:01ad  CALL 0x00d5:016f
  00d5:01b0  MOV SI,0x60
  00d5:01b3  MOV AX,word ptr [BP + 0xc]
  00d5:01b6  SUB AX,word ptr [BP + 0x10]
  00d5:01b9  ADD AX,0x1
  00d5:01bc  TEST byte ptr [BP + 0x12],0x2
  00d5:01c0  JZ 0x00d5:01c5
  00d5:01c2  SUB AX,0x1
  00d5:01c5  TEST byte ptr [BP + 0x12],0x1
  00d5:01c9  JZ 0x00d5:01ce
  00d5:01cb  SUB AX,0x1
  00d5:01ce  MOV [0x79],AX
  00d5:01d1  MOV AX,word ptr [BP + 0xe]
  00d5:01d4  MOV [0x77],AX
  00d5:01d7  MOV AX,word ptr [BP + 0xa]
  00d5:01da  SUB AX,word ptr [BP + 0xe]
  00d5:01dd  ADD AX,0x1
  00d5:01e0  TEST byte ptr [BP + 0x12],0x4
  00d5:01e4  JZ 0x00d5:01e9
  00d5:01e6  SUB AX,0x1
  00d5:01e9  TEST byte ptr [BP + 0x12],0x8
  00d5:01ed  JZ 0x00d5:01f6
  00d5:01ef  SUB AX,0x1
  00d5:01f2  INC word ptr [0x77]
  00d5:01f6  MOV [0x7b],AX
  00d5:01f9  MOV byte ptr [0x76],0x0
  00d5:01fe  MOV DI,word ptr [BP + 0xe]
  00d5:0201  CMP DI,0x80
  00d5:0205  JNC 0x00d5:021b
  00d5:0207  MOV AX,word ptr [BP + 0xa]
  00d5:020a  CMP AX,0x80
  00d5:020d  JC 0x00d5:0214
  00d5:020f  MOV byte ptr [0x76],0xff
  00d5:0214  MOV AX,[0x7d]
  00d5:0217  MOV AX,ES
  00d5:0219  JMP 0x00d5:0220
  00d5:021b  MOV AX,[0x7f]
  00d5:021e  MOV AX,ES
  00d5:0220  MOV CL,0x8
  00d5:0222  SHL DI,CL
  00d5:0224  OR DI,word ptr [BP + 0x10]
  00d5:0227  SHL DI,0x1
  00d5:0229  RET
