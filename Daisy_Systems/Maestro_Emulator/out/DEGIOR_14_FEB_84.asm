
DEGIOR_14_FEB_84_0002:
  0033:0002  PUSH DS
  0033:0003  MOV DS,word ptr CS:[0x0]
  0033:0008  PUSH BP
  0033:0009  MOV BP,SP
  0033:000b  SUB SP,0x38
  0033:000e  LES BX,[BP + 0x8]
  0033:0011  LES BX,ES:[BX + 0xb]
  0033:0015  MOV word ptr [BP + -0x4],BX
  0033:0018  MOV word ptr [BP + -0x2],ES
  0033:001b  LES AX,ES:[BX + 0x24]
  0033:001f  MOV word ptr [BP + -0x8],AX
  0033:0022  MOV word ptr [BP + -0x6],ES
  0033:0025  MOV BX,AX
  0033:0027  LEA AX,[BX + 0x4]
  0033:002a  MOV word ptr [BP + -0xc],AX
  0033:002d  MOV word ptr [BP + -0xa],ES
  0033:0030  LES BX,[BP + -0x4]
  0033:0033  LES BX,ES:[BX + 0x30]
  0033:0037  MOV word ptr [BP + -0x16],BX
  0033:003a  MOV word ptr [BP + -0x14],ES
  0033:003d  MOV AX,word ptr ES:[BX]
  0033:0040  MOV word ptr [BP + -0x1c],AX
  0033:0043  OR AX,AX
  0033:0045  JL 0x0033:0060
  0033:0047  LEA BX,[BX + 0x2]
  0033:004a  MOV word ptr [BP + -0x1a],BX
  0033:004d  MOV word ptr [BP + -0x18],ES
  0033:0050  MOV CX,0x6
  0033:0053  IMUL CX
  0033:0055  MOV SI,AX
  0033:0057  MOV AX,word ptr ES:[BX + SI + 0x4]
  0033:005b  MOV word ptr [BP + -0x20],AX
  0033:005e  JMP 0x0033:0065
  0033:0060  MOV word ptr [BP + -0x20],0x0
  0033:0065  MOV byte ptr [BP + -0x37],0x0
  0033:0069  MOV AL,byte ptr [BP + -0x37]
  0033:006c  RCR AL,0x1
  0033:006e  JNC 0x0033:0073
  0033:0070  JMP 0x0033:0127
  0033:0073  LES BX,[BP + -0x8]
  0033:0076  MOV AX,word ptr ES:[BX + 0x2]
  0033:007a  MOV word ptr [BP + -0x1e],AX
  0033:007d  CMP AX,word ptr [BP + -0x20]
  0033:0080  JGE 0x0033:0085
  0033:0082  JMP 0x0033:0121
  0033:0085  MOV CX,0x10
  0033:0088  IMUL CX
  0033:008a  LES BX,[BP + -0xc]
  0033:008d  MOV SI,AX
  0033:008f  LEA BX,[BX + SI]
  0033:0091  MOV word ptr [BP + -0x10],BX
  0033:0094  MOV word ptr [BP + -0xe],ES
  0033:0097  MOV AX,word ptr ES:[BX + 0xa]
  0033:009b  MOV word ptr [BP + -0x12],AX
  0033:009e  CMP AX,0x11
  0033:00a1  JZ 0x0033:00ad
  0033:00a3  CMP AX,0x12
  0033:00a6  JZ 0x0033:00ad
  0033:00a8  CMP AX,0x14
  0033:00ab  JNZ 0x0033:00ba
  0033:00ad  MOV AX,word ptr [BP + -0x1e]
  0033:00b0  DEC AX
  0033:00b1  LES BX,[BP + -0x8]
  0033:00b4  MOV word ptr ES:[BX + 0x2],AX
  0033:00b8  JMP 0x0033:0069
  0033:00ba  CMP word ptr [BP + -0x12],0x10
  0033:00be  JNZ 0x0033:0113
  0033:00c0  LES BX,[BP + -0x10]
  0033:00c3  LES BX,ES:[BX]
  0033:00c6  MOV word ptr [BP + -0x24],BX
  0033:00c9  MOV word ptr [BP + -0x22],ES
  0033:00cc  MOV AX,0x0
  0033:00cf  MOV word ptr ES:[BX + 0x13],AX
  0033:00d3  MOV word ptr ES:[BX + 0x15],AX
  0033:00d7  MOV AX,0xffff
  0033:00da  MOV word ptr ES:[BX + 0xd],AX
  0033:00de  MOV word ptr ES:[BX + 0xf],AX
  0033:00e2  LES BX,ES:[BX + 0x7]
  0033:00e6  PUSH ES
  0033:00e7  PUSH BX
  0033:00e8  LES BX,[BP + -0x24]
  0033:00eb  PUSH word ptr ES:[BX + 0x5]
  0033:00ef  PUSH word ptr ES:[BX + 0x3]
  0033:00f3  LEA AX,[BP + -0x34]
  0033:00f6  PUSH SS
  0033:00f7  PUSH AX
  0033:00f8  CALLF 0x01f3:0075
  0033:00fd  CMP AX,0x2
  0033:0100  JL 0x0033:0113
  0033:0102  MOV AX,word ptr [BP + -0x28]
  0033:0105  MOV DX,word ptr [BP + -0x26]
  0033:0108  LES BX,[BP + -0x24]
  0033:010b  MOV word ptr ES:[BX + 0xd],AX
  0033:010f  MOV word ptr ES:[BX + 0xf],DX
  0033:0113  MOV AX,0x0
  0033:0116  LES BX,[BP + -0x10]
  0033:0119  MOV word ptr ES:[BX + 0xc],AX
  0033:011d  MOV word ptr ES:[BX + 0xe],AX
  0033:0121  MOV byte ptr [BP + -0x37],0xff
  0033:0125  JMP 0x0033:00b8
  0033:0127  MOV AX,word ptr [BP + -0x1c]
  0033:012a  OR AX,AX
  0033:012c  JL 0x0033:0141
  0033:012e  LES BX,[BP + -0x8]
  0033:0131  MOV CX,word ptr ES:[BX + 0x2]
  0033:0135  CMP CX,word ptr [BP + -0x20]
  0033:0138  JGE 0x0033:0141
  0033:013a  DEC AX
  0033:013b  LES BX,[BP + -0x16]
  0033:013e  MOV word ptr ES:[BX],AX
  0033:0141  MOV SP,BP
  0033:0143  POP BP
  0033:0144  POP DS
  0033:0145  RETF 0x4
