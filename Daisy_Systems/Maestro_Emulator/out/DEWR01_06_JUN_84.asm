
DEWR01_06_JUN_84_0002:
  01ce:0002  PUSH DS
  01ce:0003  MOV DS,word ptr CS:[0x0]
  01ce:0008  PUSH BP
  01ce:0009  MOV BP,SP
  01ce:000b  SUB SP,0x1a
  01ce:000e  LES SI,[BP + 0x8]
  01ce:0011  LEA DI,[BP + -0x19]
  01ce:0014  MOV CX,0x19
  01ce:0017  PUSH DS
  01ce:0018  PUSH ES
  01ce:0019  PUSH SS
  01ce:001a  POP ES
  01ce:001b  POP DS
  01ce:001c  CLD
  01ce:001d  MOVSB.REP ES:DI,SI
  01ce:001f  POP DS
  01ce:0020  MOV AX,word ptr [BP + 0xa]
  01ce:0023  MOV CX,word ptr [BP + 0x8]
  01ce:0026  MOV DX,0x19
  01ce:0029  ADD CX,DX
  01ce:002b  PUSH AX
  01ce:002c  MOV BX,word ptr [BP + 0x8]
  01ce:002f  ADD BX,0x12
  01ce:0032  POP SI
  01ce:0033  LES DI,[BP + 0x8]
  01ce:0036  PUSH CX
  01ce:0037  MOV CX,word ptr ES:[DI + 0x1]
  01ce:003b  SUB CX,DX
  01ce:003d  SUB CX,0xe
  01ce:0040  MOV DI,BX
  01ce:0042  XCHG word ptr [BP + -0x1c],SI
  01ce:0045  POP ES
  01ce:0046  PUSH DS
  01ce:0047  MOV AX,DS
  01ce:0049  CLD
  01ce:004a  MOVSB.REP ES:DI,SI
  01ce:004c  POP DS
  01ce:004d  MOV AL,byte ptr [BP + -0x1]
  01ce:0050  LES BX,[BP + 0x8]
  01ce:0053  MOV byte ptr ES:[BX + 0x11],AL
  01ce:0057  MOV AL,byte ptr [BP + -0x16]
  01ce:005a  MOV byte ptr ES:[BX + 0x3],AL
  01ce:005e  MOV AX,word ptr [BP + -0x3]
  01ce:0061  MOV CX,0x4
  01ce:0064  SUB AX,CX
  01ce:0066  MOV word ptr ES:[BX + 0xf],AX
  01ce:006a  ADD AX,0x12
  01ce:006d  SUB AX,CX
  01ce:006f  MOV word ptr ES:[BX + 0x1],AX
  01ce:0073  MOV byte ptr ES:[BX + 0xe],0x1
  01ce:0078  MOV SP,BP
  01ce:007a  POP BP
  01ce:007b  POP DS
  01ce:007c  RETF 0x4
