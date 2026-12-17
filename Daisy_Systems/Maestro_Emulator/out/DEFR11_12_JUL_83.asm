
DEFR11_12_JUL_83_0002:
  016c:0002  PUSH DS
  016c:0003  MOV DS,word ptr CS:[0x0]
  016c:0008  PUSH BP
  016c:0009  MOV BP,SP
  016c:000b  SUB SP,0x8
  016c:000e  LES BX,[BP + 0xc]
  016c:0011  PUSH word ptr ES:[BX + 0x8]
  016c:0015  LES BX,[BP + 0x8]
  016c:0018  PUSH word ptr ES:[BX + 0xa]
  016c:001c  CALLF 0x01e2:0240
  016c:0021  MOV word ptr [BP + -0x2],AX
  016c:0024  LES BX,[BP + 0xc]
  016c:0027  PUSH word ptr ES:[BX + 0xa]
  016c:002b  LES BX,[BP + 0x8]
  016c:002e  PUSH word ptr ES:[BX + 0xc]
  016c:0032  CALLF 0x01e2:0240
  016c:0037  MOV word ptr [BP + -0x4],AX
  016c:003a  LES BX,[BP + 0xc]
  016c:003d  MOV AX,word ptr ES:[BX + 0x8]
  016c:0041  ADD AX,word ptr ES:[BX + 0xe]
  016c:0045  PUSH AX
  016c:0046  LES BX,[BP + 0x8]
  016c:0049  MOV AX,word ptr ES:[BX + 0xa]
  016c:004d  ADD AX,word ptr ES:[BX + 0x12]
  016c:0051  PUSH AX
  016c:0052  CALLF 0x01e2:0259
  016c:0057  MOV word ptr [BP + -0x6],AX
  016c:005a  LES BX,[BP + 0xc]
  016c:005d  MOV AX,word ptr ES:[BX + 0xa]
  016c:0061  ADD AX,word ptr ES:[BX + 0xc]
  016c:0065  PUSH AX
  016c:0066  LES BX,[BP + 0x8]
  016c:0069  MOV AX,word ptr ES:[BX + 0xc]
  016c:006d  ADD AX,word ptr ES:[BX + 0x14]
  016c:0071  PUSH AX
  016c:0072  CALLF 0x01e2:0259
  016c:0077  MOV word ptr [BP + -0x8],AX
  016c:007a  MOV CX,word ptr [BP + -0x2]
  016c:007d  LES BX,[BP + 0xc]
  016c:0080  MOV word ptr ES:[BX + 0x8],CX
  016c:0084  MOV DX,word ptr [BP + -0x4]
  016c:0087  MOV word ptr ES:[BX + 0xa],DX
  016c:008b  MOV AX,word ptr [BP + -0x6]
  016c:008e  SUB AX,CX
  016c:0090  INC AX
  016c:0091  MOV word ptr ES:[BX + 0xe],AX
  016c:0095  MOV AX,word ptr [BP + -0x8]
  016c:0098  SUB AX,DX
  016c:009a  INC AX
  016c:009b  MOV word ptr ES:[BX + 0xc],AX
  016c:009f  MOV SP,BP
  016c:00a1  POP BP
  016c:00a2  POP DS
  016c:00a3  RETF 0x8
