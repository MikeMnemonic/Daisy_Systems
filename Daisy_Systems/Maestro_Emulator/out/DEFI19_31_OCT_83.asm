
DEFI19_31_OCT_83_0002:
  014a:0002  PUSH DS
  014a:0003  MOV DS,word ptr CS:[0x0]
  014a:0008  PUSH BP
  014a:0009  MOV BP,SP
  014a:000b  SUB SP,0xe
  014a:000e  MOV AX,word ptr [BP + 0x12]
  014a:0011  MOV CX,word ptr [BP + 0x10]
  014a:0014  ADD CX,0x8
  014a:0017  PUSH AX
  014a:0018  MOV word ptr [BP + -0x4],CX
  014a:001b  MOV word ptr [BP + -0x2],AX
  014a:001e  MOV AX,word ptr [BP + 0x10]
  014a:0021  LES BX,[BP + 0x10]
  014a:0024  ADD AX,word ptr ES:[BX + 0x5]
  014a:0028  DEC AX
  014a:0029  POP CX
  014a:002a  MOV word ptr [BP + -0xc],AX
  014a:002d  MOV word ptr [BP + -0xa],CX
  014a:0030  MOV AX,word ptr ES:[BX]
  014a:0033  ADD word ptr [BP + 0xe],AX
  014a:0036  MOV AX,word ptr ES:[BX + 0x2]
  014a:003a  ADD word ptr [BP + 0xc],AX
  014a:003d  MOV AX,word ptr [BP + -0x4]
  014a:0040  CMP AX,word ptr [BP + -0xc]
  014a:0043  JC 0x014a:0048
  014a:0045  JMP 0x014a:0124
  014a:0048  LES BX,[BP + -0x4]
  014a:004b  CMP byte ptr ES:[BX],0x4
  014a:004f  JBE 0x014a:0054
  014a:0051  JMP 0x014a:0124
  014a:0054  LES BX,[BP + -0x4]
  014a:0057  MOV BL,byte ptr ES:[BX]
  014a:005a  MOV BH,0x0
  014a:005c  SHL BX,0x1
  014a:005e  JMP word ptr CS:[BX + 0x63]
  014a:006b  PUSH word ptr [BP + 0xe]
  014a:006e  PUSH word ptr [BP + 0xc]
  014a:0071  MOV AX,0x1
  014a:0074  PUSH AX
  014a:0075  LES BX,[BP + -0x4]
  014a:0078  PUSH word ptr ES:[BX + 0x1]
  014a:007c  PUSH word ptr [BP + 0xa]
  014a:007f  PUSH word ptr [BP + 0x8]
  014a:0082  CALLF 0x0146:0002
  014a:0087  MOV byte ptr [BP + -0xd],AL
  014a:008a  LES BX,[BP + -0x4]
  014a:008d  MOV AX,word ptr ES:[BX + 0x1]
  014a:0091  ADD word ptr [BP + 0xe],AX
  014a:0094  JMP 0x014a:0102
  014a:0096  LES BX,[BP + -0x4]
  014a:0099  MOV AX,word ptr ES:[BX + 0x1]
  014a:009d  MOV CX,word ptr [BP + 0xe]
  014a:00a0  SUB CX,AX
  014a:00a2  MOV word ptr [BP + 0xe],CX
  014a:00a5  INC CX
  014a:00a6  PUSH CX
  014a:00a7  PUSH word ptr [BP + 0xc]
  014a:00aa  MOV DI,0x1
  014a:00ad  PUSH DI
  014a:00ae  JMP 0x014a:00f3
  014a:00b0  PUSH word ptr [BP + 0xe]
  014a:00b3  PUSH word ptr [BP + 0xc]
  014a:00b6  LES BX,[BP + -0x4]
  014a:00b9  PUSH word ptr ES:[BX + 0x1]
  014a:00bd  MOV AX,0x1
  014a:00c0  PUSH AX
  014a:00c1  PUSH word ptr [BP + 0xa]
  014a:00c4  PUSH word ptr [BP + 0x8]
  014a:00c7  CALLF 0x0146:0002
  014a:00cc  MOV byte ptr [BP + -0xd],AL
  014a:00cf  LES BX,[BP + -0x4]
  014a:00d2  MOV AX,word ptr ES:[BX + 0x1]
  014a:00d6  ADD word ptr [BP + 0xc],AX
  014a:00d9  JMP 0x014a:0102
  014a:00db  LES BX,[BP + -0x4]
  014a:00de  MOV AX,word ptr ES:[BX + 0x1]
  014a:00e2  MOV CX,word ptr [BP + 0xc]
  014a:00e5  SUB CX,AX
  014a:00e7  MOV word ptr [BP + 0xc],CX
  014a:00ea  PUSH word ptr [BP + 0xe]
  014a:00ed  INC CX
  014a:00ee  PUSH CX
  014a:00ef  PUSH AX
  014a:00f0  MOV AX,0x1
  014a:00f3  PUSH AX
  014a:00f4  PUSH word ptr [BP + 0xa]
  014a:00f7  PUSH word ptr [BP + 0x8]
  014a:00fa  CALLF 0x0146:0002
  014a:00ff  MOV byte ptr [BP + -0xd],AL
  014a:0102  LES AX,[BP + -0x4]
  014a:0105  MOV word ptr [BP + -0x8],AX
  014a:0108  MOV word ptr [BP + -0x6],ES
  014a:010b  MOV AL,0xff
  014a:010d  CMP byte ptr [BP + -0xd],AL
  014a:0110  JZ 0x014a:0126
  014a:0112  MOV AX,word ptr [BP + -0x4]
  014a:0115  ADD AX,0x4
  014a:0118  MOV CX,word ptr [BP + -0x2]
  014a:011b  MOV word ptr [BP + -0x4],AX
  014a:011e  MOV word ptr [BP + -0x2],CX
  014a:0121  JMP 0x014a:003d
  014a:0124  MOV AL,0x0
  014a:0126  MOV SP,BP
  014a:0128  POP BP
  014a:0129  POP DS
  014a:012a  RETF 0xc
