
DEFR10_12_JUL_83_0002:
  016a:0002  PUSH DS
  016a:0003  MOV DS,word ptr CS:[0x0]
  016a:0008  PUSH BP
  016a:0009  MOV BP,SP
  016a:000b  PUSH CX
  016a:000c  PUSH CX
  016a:000d  MOV AX,word ptr [BP + 0xc]
  016a:0010  LES BX,[BP + 0xc]
  016a:0013  ADD AX,word ptr ES:[BX + 0x1]
  016a:0017  MOV CX,word ptr [BP + 0xe]
  016a:001a  MOV word ptr [BP + -0x4],AX
  016a:001d  MOV word ptr [BP + -0x2],CX
  016a:0020  MOV DL,0x1
  016a:0022  LES BX,[BP + 0x8]
  016a:0025  MOV byte ptr ES:[BX],DL
  016a:0028  MOV byte ptr ES:[BX + 0x3],0x3
  016a:002d  MOV byte ptr ES:[BX + 0x4],DL
  016a:0031  MOV SI,0x0
  016a:0034  MOV word ptr ES:[BX + 0x5],SI
  016a:0038  MOV word ptr ES:[BX + 0x7],SI
  016a:003c  MOV byte ptr ES:[BX + 0x11],DL
  016a:0040  XCHG AX,SI
  016a:0041  MOV byte ptr ES:[BX + 0x9],AL
  016a:0045  MOV DH,0x0
  016a:0047  MOV word ptr ES:[BX + 0x14],DX
  016a:004b  MOV AX,word ptr [BP + 0x10]
  016a:004e  MOV word ptr ES:[BX + 0x12],AX
  016a:0052  PUSH ES
  016a:0053  MOV CX,ES
  016a:0055  MOV DX,word ptr ES:[SI + 0xa]
  016a:0059  POP ES
  016a:005a  MOV word ptr ES:[BX + 0xa],DX
  016a:005e  PUSH ES
  016a:005f  MOV CX,ES
  016a:0061  MOV CX,word ptr ES:[SI + 0xc]
  016a:0065  POP ES
  016a:0066  MOV word ptr ES:[BX + 0xc],CX
  016a:006a  PUSH AX
  016a:006b  CALLF 0x019a:0002
  016a:0070  LES BX,[BP + 0x8]
  016a:0073  MOV word ptr ES:[BX + 0x1],AX
  016a:0077  MOV byte ptr ES:[BX + 0xe],0x0
  016a:007c  SUB AX,0xe
  016a:007f  MOV word ptr ES:[BX + 0xf],AX
  016a:0083  MOV SI,word ptr [BP + 0x10]
  016a:0086  SHL SI,0x1
  016a:0088  MOV word ptr ES:[BX + SI + 0x16],0xffff
  016a:008e  LES BX,[BP + 0x12]
  016a:0091  PUSH ES
  016a:0092  PUSH BX
  016a:0093  LES BX,[BP + 0x8]
  016a:0096  LEA AX,[BX + 0x16]
  016a:0099  PUSH ES
  016a:009a  PUSH AX
  016a:009b  PUSH word ptr [BP + 0x10]
  016a:009e  CALLF 0x0194:0002
  016a:00a3  MOV SP,BP
  016a:00a5  POP BP
  016a:00a6  POP DS
  016a:00a7  RETF 0xe
