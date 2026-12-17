
HELPRT_08_AUG_84_0002:
  00f6:0002  PUSH DS
  00f6:0003  MOV DS,word ptr CS:[0x0]
  00f6:0008  PUSH BP
  00f6:0009  MOV BP,SP
  00f6:000b  MOV AX,0x0
  00f6:000e  PUSH DS
  00f6:000f  PUSH AX
  00f6:0010  MOV AX,0x0
  00f6:0013  PUSH AX
  00f6:0014  CALLF 0x01fa:005a
  00f6:0019  CMP AX,-0x1
  00f6:001c  JLE 0x00f6:0038
  00f6:001e  MOV AX,0x6f
  00f6:0021  PUSH DS
  00f6:0022  PUSH AX
  00f6:0023  MOV AX,0x32
  00f6:0026  PUSH DS
  00f6:0027  PUSH AX
  00f6:0028  MOV AL,0xe
  00f6:002a  PUSH AX
  00f6:002b  MOV AX,0x0
  00f6:002e  PUSH AX
  00f6:002f  PUSH AX
  00f6:0030  CALLF 0x01fa:0156
  00f6:0035  CMP AX,-0x1
  00f6:0038  JG 0x00f6:003d
  00f6:003a  JMP 0x00f6:020f
  00f6:003d  MOV AL,0x1
  00f6:003f  MOV [0x53],AL
  00f6:0042  MOV CX,0x0
  00f6:0045  MOV word ptr [0x54],CX
  00f6:0049  MOV DL,byte ptr [BP + 0xe]
  00f6:004c  ADD DL,0x9
  00f6:004f  MOV DH,0x0
  00f6:0051  MOV word ptr [0x56],DX
  00f6:0055  MOV DX,0x6e
  00f6:0058  MOV word ptr [0x58],DX
  00f6:005c  MOV BX,0xf7
  00f6:005f  MOV AL,byte ptr [BP + 0xe]
  00f6:0062  MOV AH,0x0
  00f6:0064  SUB BX,AX
  00f6:0066  MOV word ptr [0x5a],BX
  00f6:006a  MOV word ptr [0x5c],DX
  00f6:006e  MOV word ptr [0x5e],0x2e
  00f6:0074  MOV byte ptr [0x60],0x26
  00f6:0079  MOV byte ptr [0x61],0x1
  00f6:007e  MOV SI,0x66
  00f6:0081  MOV word ptr [0x62],SI
  00f6:0085  MOV word ptr [0x64],DS
  00f6:0089  MOV word ptr [0x66],CX
  00f6:008d  MOV word ptr [0x68],CX
  00f6:0091  XCHG AX,BX
  00f6:0092  MOV CX,0x2
  00f6:0095  XOR DX,DX
  00f6:0097  DIV CX
  00f6:0099  MOV [0x6a],AX
  00f6:009c  MOV word ptr [0x6c],0x6e
  00f6:00a2  MOV byte ptr [0x6e],0x20
  00f6:00a7  CMP byte ptr [BP + 0xc],0xff
  00f6:00ab  JNZ 0x00f6:00b1
  00f6:00ad  SUB word ptr [0x5e],BX
  00f6:00b1  MOV AX,0x6
  00f6:00b4  MOV [0x2],AX
  00f6:00b7  MOV word ptr [0x4],DS
  00f6:00bb  MOV AX,0x2
  00f6:00be  PUSH DS
  00f6:00bf  PUSH AX
  00f6:00c0  MOV AX,0x0
  00f6:00c3  PUSH AX
  00f6:00c4  MOV AX,0xc
  00f6:00c7  PUSH AX
  00f6:00c8  MOV AX,0x1
  00f6:00cb  PUSH AX
  00f6:00cc  PUSH word ptr [0x0]
  00f6:00d0  CALLF 0x01fa:0009
  00f6:00d5  MOV [0x34],AX
  00f6:00d8  CMP AX,-0x1
  00f6:00db  JLE 0x00f6:0131
  00f6:00dd  MOV AL,byte ptr [BP + 0x12]
  00f6:00e0  MOV [0x20],AL
  00f6:00e3  MOV AL,byte ptr [BP + 0x10]
  00f6:00e6  MOV [0x21],AL
  00f6:00e9  MOV AX,0x53
  00f6:00ec  MOV [0x22],AX
  00f6:00ef  MOV word ptr [0x24],DS
  00f6:00f3  PUSH word ptr [0x32]
  00f6:00f7  LES BX,[0x2]
  00f6:00fb  PUSH ES
  00f6:00fc  PUSH BX
  00f6:00fd  CALLF 0x01fa:0012
  00f6:0102  MOV [0x34],AX
  00f6:0105  CMP AX,-0x1
  00f6:0108  JLE 0x00f6:016d
  00f6:010a  CMP word ptr [0x1e],-0x1
  00f6:010f  JLE 0x00f6:016d
  00f6:0111  MOV AX,0x26
  00f6:0114  PUSH DS
  00f6:0115  PUSH AX
  00f6:0116  MOV AX,0x2a
  00f6:0119  PUSH AX
  00f6:011a  MOV AX,0xb
  00f6:011d  PUSH AX
  00f6:011e  MOV AX,0x1
  00f6:0121  PUSH AX
  00f6:0122  PUSH word ptr [0x0]
  00f6:0126  CALLF 0x01fa:0009
  00f6:012b  MOV [0x34],AX
  00f6:012e  CMP AX,-0x1
  00f6:0131  JLE 0x00f6:016d
  00f6:0133  MOV AL,byte ptr [BP + 0x12]
  00f6:0136  LES BX,[0x26]
  00f6:013a  MOV byte ptr ES:[BX + 0x1a],AL
  00f6:013e  MOV AL,byte ptr [BP + 0x10]
  00f6:0141  MOV byte ptr ES:[BX + 0x1b],AL
  00f6:0145  MOV AL,0x0
  00f6:0147  MOV byte ptr ES:[BX + 0x1c],AL
  00f6:014b  MOV AH,0x0
  00f6:014d  MOV word ptr ES:[BX + 0x1d],AX
  00f6:0151  MOV word ptr ES:[BX + 0x22],0xffff
  00f6:0157  MOV CX,0x2a
  00f6:015a  PUSH DS
  00f6:015b  PUSH CX
  00f6:015c  MOV DI,0x0
  00f6:015f  PUSH DI
  00f6:0160  MOV DI,0xf
  00f6:0163  PUSH DI
  00f6:0164  PUSH AX
  00f6:0165  CALLF 0x01fa:0087
  00f6:016a  CMP AX,-0x1
  00f6:016d  JLE 0x00f6:01de
  00f6:016f  LES BX,[0x2a]
  00f6:0173  MOV byte ptr ES:[BX],0x3
  00f6:0177  MOV AX,[0x0]
  00f6:017a  MOV word ptr ES:[BX + 0x7],AX
  00f6:017e  PUSH ES
  00f6:017f  LES CX,[0x26]
  00f6:0183  PUSH ES
  00f6:0184  MOV ES,word ptr [BP + -0x2]
  00f6:0187  MOV word ptr ES:[BX + 0xb],CX
  00f6:018b  POP DX
  00f6:018c  MOV word ptr ES:[BX + 0xd],DX
  00f6:0190  MOV CX,0x0
  00f6:0193  MOV word ptr ES:[BX + 0x9],CX
  00f6:0197  MOV DX,0x0
  00f6:019a  MOV word ptr ES:[BX + 0x3],CX
  00f6:019e  MOV word ptr ES:[BX + 0x5],DX
  00f6:01a2  LEA SI,[BX + 0x3]
  00f6:01a5  MOV word ptr [0x2e],SI
  00f6:01a9  MOV word ptr [0x30],ES
  00f6:01ad  MOV byte ptr ES:[SI],0xfd
  00f6:01b1  LES SI,[BP + 0x8]
  00f6:01b4  MOV word ptr ES:[SI],BX
  00f6:01b7  POP DI
  00f6:01b8  MOV word ptr ES:[SI + 0x2],DI
  00f6:01bc  MOV BX,0x36
  00f6:01bf  MOV word ptr [0x2],BX
  00f6:01c3  MOV word ptr [0x4],DS
  00f6:01c7  MOV BX,0x2
  00f6:01ca  PUSH DS
  00f6:01cb  PUSH BX
  00f6:01cc  PUSH CX
  00f6:01cd  MOV CX,0x1
  00f6:01d0  PUSH CX
  00f6:01d1  PUSH CX
  00f6:01d2  PUSH AX
  00f6:01d3  CALLF 0x01fa:0009
  00f6:01d8  MOV [0x34],AX
  00f6:01db  CMP AX,-0x1
  00f6:01de  JLE 0x00f6:020f
  00f6:01e0  MOV AL,byte ptr [BP + 0x12]
  00f6:01e3  MOV [0x50],AL
  00f6:01e6  MOV AL,byte ptr [BP + 0x10]
  00f6:01e9  MOV [0x51],AL
  00f6:01ec  MOV byte ptr [0x52],0x1
  00f6:01f1  PUSH word ptr [0x32]
  00f6:01f5  LES BX,[0x2]
  00f6:01f9  PUSH ES
  00f6:01fa  PUSH BX
  00f6:01fb  CALLF 0x01fa:0012
  00f6:0200  MOV [0x34],AX
  00f6:0203  CMP AX,-0x1
  00f6:0206  JLE 0x00f6:020f
  00f6:0208  CMP word ptr [0x4e],-0x1
  00f6:020d  JG 0x00f6:0214
  00f6:020f  MOV AX,0xfee6
  00f6:0212  JMP 0x00f6:0217
  00f6:0214  MOV AX,0x2
  00f6:0217  POP BP
  00f6:0218  POP DS
  00f6:0219  RETF 0xc
