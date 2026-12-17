
DETB04_12_MAR_84_0002:
  01b6:0002  PUSH DS
  01b6:0003  MOV DS,word ptr CS:[0x0]
  01b6:0008  PUSH BP
  01b6:0009  MOV BP,SP
  01b6:000b  PUSH CX
  01b6:000c  LES BX,[BP + 0x10]
  01b6:000f  LES AX,ES:[BX]
  01b6:0012  PUSH ES
  01b6:0013  LES BX,[BP + 0xc]
  01b6:0016  MOV word ptr ES:[BX],AX
  01b6:0019  POP DX
  01b6:001a  MOV word ptr ES:[BX + 0x2],DX
  01b6:001e  LES BX,[BP + 0x10]
  01b6:0021  MOV word ptr ES:[BX + 0xc],0x0
  01b6:0027  LES BX,[BP + 0x10]
  01b6:002a  MOV AX,word ptr ES:[BX + 0xc]
  01b6:002e  CMP AX,word ptr ES:[BX + 0x8]
  01b6:0032  JNC 0x01b6:0085
  01b6:0034  MOV CX,word ptr ES:[BX + 0x4]
  01b6:0038  LES SI,[BP + 0xc]
  01b6:003b  LES DI,ES:[SI]
  01b6:003e  PUSH ES
  01b6:003f  LES SI,[BP + 0x8]
  01b6:0042  PUSH DS
  01b6:0043  PUSH ES
  01b6:0044  MOV ES,word ptr [BP + -0x4]
  01b6:0047  POP DS
  01b6:0048  CLD
  01b6:0049  MOV DX,CX
  01b6:004b  JCXZ 0x01b6:0053
  01b6:004d  CMPSB.REPE ES:DI,SI
  01b6:004f  JZ 0x01b6:0049
  01b6:0051  SUB DX,CX
  01b6:0053  DEC DX
  01b6:0054  POP DS
  01b6:0055  CMP DX,-0x1
  01b6:0058  POP CX
  01b6:0059  JNZ 0x01b6:0067
  01b6:005b  LES BX,[BP + 0x10]
  01b6:005e  INC word ptr ES:[BX + 0xc]
  01b6:0062  MOV AX,0x2
  01b6:0065  JMP 0x01b6:009f
  01b6:0067  LES BX,[BP + 0x10]
  01b6:006a  INC word ptr ES:[BX + 0xc]
  01b6:006e  MOV AX,word ptr ES:[BX + 0x6]
  01b6:0072  LES BX,[BP + 0xc]
  01b6:0075  ADD AX,word ptr ES:[BX]
  01b6:0078  MOV CX,word ptr ES:[BX + 0x2]
  01b6:007c  MOV word ptr ES:[BX],AX
  01b6:007f  MOV word ptr ES:[BX + 0x2],CX
  01b6:0083  JMP 0x01b6:0027
  01b6:0085  LES BX,[BP + 0x10]
  01b6:0088  MOV AX,word ptr ES:[BX + 0x8]
  01b6:008c  MOV word ptr ES:[BX + 0xc],AX
  01b6:0090  PUSH ES
  01b6:0091  PUSH BX
  01b6:0092  LES BX,[BP + 0xc]
  01b6:0095  PUSH ES
  01b6:0096  PUSH BX
  01b6:0097  CALLF 0x01c6:0002
  01b6:009c  MOV word ptr [BP + -0x2],AX
  01b6:009f  MOV SP,BP
  01b6:00a1  POP BP
  01b6:00a2  POP DS
  01b6:00a3  RETF 0xc

DETB04_12_MAR_84_00a6:
  01b6:00a6  PUSH DS
  01b6:00a7  MOV DS,word ptr CS:[0x0]
  01b6:00ac  PUSH BP
  01b6:00ad  MOV BP,SP
  01b6:00af  PUSH CX
  01b6:00b0  LES BX,[BP + 0x12]
  01b6:00b3  LES AX,ES:[BX]
  01b6:00b6  PUSH ES
  01b6:00b7  LES BX,[BP + 0xe]
  01b6:00ba  MOV word ptr ES:[BX],AX
  01b6:00bd  POP DX
  01b6:00be  MOV word ptr ES:[BX + 0x2],DX
  01b6:00c2  LES BX,[BP + 0x12]
  01b6:00c5  MOV word ptr ES:[BX + 0xc],0x0
  01b6:00cb  LES BX,[BP + 0x12]
  01b6:00ce  MOV AX,word ptr ES:[BX + 0xc]
  01b6:00d2  CMP AX,word ptr [BP + 0x8]
  01b6:00d5  JNC 0x01b6:0121
  01b6:00d7  INC word ptr ES:[BX + 0xc]
  01b6:00db  MOV CX,word ptr ES:[BX + 0x4]
  01b6:00df  LES BX,[BP + 0xe]
  01b6:00e2  LES DI,ES:[BX]
  01b6:00e5  PUSH ES
  01b6:00e6  LES SI,[BP + 0xa]
  01b6:00e9  PUSH DS
  01b6:00ea  PUSH ES
  01b6:00eb  MOV ES,word ptr [BP + -0x4]
  01b6:00ee  POP DS
  01b6:00ef  CLD
  01b6:00f0  MOV DX,CX
  01b6:00f2  JCXZ 0x01b6:00fa
  01b6:00f4  CMPSB.REPE ES:DI,SI
  01b6:00f6  JZ 0x01b6:00f0
  01b6:00f8  SUB DX,CX
  01b6:00fa  DEC DX
  01b6:00fb  POP DS
  01b6:00fc  CMP DX,-0x1
  01b6:00ff  POP CX
  01b6:0100  JNZ 0x01b6:0107
  01b6:0102  MOV AX,0x2
  01b6:0105  JMP 0x01b6:013b
  01b6:0107  LES BX,[BP + 0x12]
  01b6:010a  MOV AX,word ptr ES:[BX + 0x6]
  01b6:010e  LES BX,[BP + 0xe]
  01b6:0111  ADD AX,word ptr ES:[BX]
  01b6:0114  MOV CX,word ptr ES:[BX + 0x2]
  01b6:0118  MOV word ptr ES:[BX],AX
  01b6:011b  MOV word ptr ES:[BX + 0x2],CX
  01b6:011f  JMP 0x01b6:00cb
  01b6:0121  LES BX,[BP + 0x12]
  01b6:0124  MOV AX,word ptr ES:[BX + 0x8]
  01b6:0128  MOV word ptr ES:[BX + 0xc],AX
  01b6:012c  PUSH ES
  01b6:012d  PUSH BX
  01b6:012e  LES BX,[BP + 0xe]
  01b6:0131  PUSH ES
  01b6:0132  PUSH BX
  01b6:0133  CALLF 0x01c6:0002
  01b6:0138  MOV word ptr [BP + -0x2],AX
  01b6:013b  MOV SP,BP
  01b6:013d  POP BP
  01b6:013e  POP DS
  01b6:013f  RETF 0xe
