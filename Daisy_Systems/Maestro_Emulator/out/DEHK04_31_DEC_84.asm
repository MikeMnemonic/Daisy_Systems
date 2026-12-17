
DEHK04_31_DEC_84_0002:
  017c:0002  PUSH DS
  017c:0003  MOV DS,word ptr CS:[0x0]
  017c:0008  PUSH BP
  017c:0009  MOV BP,SP
  017c:000b  SUB SP,0x1a
  017c:000e  LES BX,[BP + 0x8]
  017c:0011  LES AX,ES:[BX + 0x1a]
  017c:0015  MOV word ptr [BP + -0x4],AX
  017c:0018  MOV word ptr [BP + -0x2],ES
  017c:001b  LES BX,[BP + 0x8]
  017c:001e  LES BX,ES:[BX + 0x2]
  017c:0022  MOV word ptr [BP + -0x8],BX
  017c:0025  MOV word ptr [BP + -0x6],ES
  017c:0028  MOV AL,byte ptr ES:[BX]
  017c:002b  RCR AL,0x1
  017c:002d  JC 0x017c:0041
  017c:002f  MOV AX,0x0
  017c:0032  MOV word ptr ES:[BX + 0x8e],AX
  017c:0037  MOV word ptr ES:[BX + 0x90],AX
  017c:003c  MOV AX,0x2
  017c:003f  JMP 0x017c:0078
  017c:0041  LES BX,[BP + 0x8]
  017c:0044  PUSH ES
  017c:0045  PUSH BX
  017c:0046  MOV AX,0x0
  017c:0049  PUSH DS
  017c:004a  PUSH AX
  017c:004b  MOV AL,0x44
  017c:004d  PUSH AX
  017c:004e  LEA AX,[BP + -0x14]
  017c:0051  PUSH SS
  017c:0052  PUSH AX
  017c:0053  CALLF 0x0019:0239
  017c:0058  MOV word ptr [BP + -0x18],AX
  017c:005b  CMP AX,-0x1
  017c:005e  JLE 0x017c:0078
  017c:0060  LES BX,[BP + -0x4]
  017c:0063  MOV AX,word ptr ES:[BX + 0x8]
  017c:0067  MOV DX,word ptr ES:[BX + 0xa]
  017c:006b  CMP DX,word ptr [BP + -0x12]
  017c:006e  JNZ 0x017c:0073
  017c:0070  CMP AX,word ptr [BP + -0x14]
  017c:0073  JC 0x017c:007a
  017c:0075  MOV AX,0xfe25
  017c:0078  JMP 0x017c:00e6
  017c:007a  MOV byte ptr [BP + -0x1a],0x0
  017c:007e  LES BX,[BP + 0x8]
  017c:0081  PUSH ES
  017c:0082  PUSH BX
  017c:0083  MOV AX,0xf
  017c:0086  PUSH DS
  017c:0087  PUSH AX
  017c:0088  MOV AL,0x42
  017c:008a  PUSH AX
  017c:008b  LEA AX,[BP + -0x19]
  017c:008e  PUSH SS
  017c:008f  PUSH AX
  017c:0090  CALLF 0x0019:0239
  017c:0095  MOV word ptr [BP + -0x18],AX
  017c:0098  CMP AX,-0x1
  017c:009b  JLE 0x017c:003f
  017c:009d  LES BX,[BP + -0x8]
  017c:00a0  LES BX,ES:[BX + 0x6e]
  017c:00a4  PUSH ES
  017c:00a5  PUSH BX
  017c:00a6  MOV AL,0x26
  017c:00a8  PUSH AX
  017c:00a9  MOV AL,0x0
  017c:00ab  PUSH AX
  017c:00ac  MOV AL,0x1
  017c:00ae  PUSH AX
  017c:00af  MOV AX,0xffff
  017c:00b2  PUSH AX
  017c:00b3  PUSH word ptr [BP + -0x19]
  017c:00b6  MOV AX,0xeee
  017c:00b9  PUSH AX
  017c:00ba  MOV AL,0xff
  017c:00bc  PUSH AX
  017c:00bd  LES BX,[BP + -0x8]
  017c:00c0  LEA AX,[BX + 0x8e]
  017c:00c4  PUSH ES
  017c:00c5  PUSH AX
  017c:00c6  CALLF 0x01f1:003f
  017c:00cb  MOV word ptr [BP + -0x18],AX
  017c:00ce  CMP AX,-0x1
  017c:00d1  JG 0x017c:00e8
  017c:00d3  LES BX,[BP + -0x8]
  017c:00d6  MOV AX,0x0
  017c:00d9  MOV word ptr ES:[BX + 0x8e],AX
  017c:00de  MOV word ptr ES:[BX + 0x90],AX
  017c:00e3  MOV AX,0xfe31
  017c:00e6  JMP 0x017c:015d
  017c:00e8  LES BX,[BP + -0x4]
  017c:00eb  LES BX,ES:[BX]
  017c:00ee  PUSH ES
  017c:00ef  PUSH BX
  017c:00f0  LES BX,[BP + -0x8]
  017c:00f3  PUSH word ptr ES:[BX + 0x90]
  017c:00f8  PUSH word ptr ES:[BX + 0x8e]
  017c:00fd  LES BX,[BP + -0x4]
  017c:0100  PUSH word ptr ES:[BX + 0xa]
  017c:0104  PUSH word ptr ES:[BX + 0x8]
  017c:0108  CALLF 0x01f3:0063
  017c:010d  MOV word ptr [BP + -0x18],AX
  017c:0110  CMP AX,-0x1
  017c:0113  JG 0x017c:011a
  017c:0115  MOV word ptr [BP + -0x18],0xfe30
  017c:011a  LES BX,[BP + -0x4]
  017c:011d  LES BX,ES:[BX]
  017c:0120  PUSH ES
  017c:0121  PUSH BX
  017c:0122  LES BX,[BP + -0x8]
  017c:0125  PUSH word ptr ES:[BX + 0x90]
  017c:012a  PUSH word ptr ES:[BX + 0x8e]
  017c:012f  CALLF 0x01f3:002d
  017c:0134  MOV word ptr [BP + -0x16],AX
  017c:0137  CMP AX,-0x1
  017c:013a  JG 0x017c:014a
  017c:013c  LES BX,[BP + 0x8]
  017c:013f  PUSH ES
  017c:0140  PUSH BX
  017c:0141  MOV AX,0xfe2f
  017c:0144  PUSH AX
  017c:0145  CALLF 0x0182:0002
  017c:014a  LES BX,[BP + -0x8]
  017c:014d  MOV AX,0x0
  017c:0150  MOV word ptr ES:[BX + 0x8e],AX
  017c:0155  MOV word ptr ES:[BX + 0x90],AX
  017c:015a  MOV AX,word ptr [BP + -0x18]
  017c:015d  MOV SP,BP
  017c:015f  POP BP
  017c:0160  POP DS
  017c:0161  RETF 0x4
