
DEFR02_11_MAR_84_0002:
  015a:0002  PUSH DS
  015a:0003  MOV DS,word ptr CS:[0x0]
  015a:0008  PUSH BP
  015a:0009  MOV BP,SP
  015a:000b  PUSH CX
  015a:000c  PUSH CX
  015a:000d  LES BX,[BP + 0xc]
  015a:0010  MOV AX,word ptr [BP + 0xa]
  015a:0013  ADD word ptr ES:[BX + 0x8],AX
  015a:0017  MOV AX,word ptr [BP + 0x8]
  015a:001a  ADD word ptr ES:[BX + 0xa],AX
  015a:001e  PUSH ES
  015a:001f  PUSH BX
  015a:0020  MOV AX,0x0
  015a:0023  MOV DX,AX
  015a:0025  PUSH DX
  015a:0026  PUSH AX
  015a:0027  MOV AL,0xff
  015a:0029  PUSH AX
  015a:002a  PUSH AX
  015a:002b  CALLF 0x0130:0002
  015a:0030  MOV word ptr [BP + -0x4],BX
  015a:0033  MOV word ptr [BP + -0x2],ES
  015a:0036  LES AX,[BP + -0x4]
  015a:0039  MOV DI,ES
  015a:003b  OR DI,AX
  015a:003d  JZ 0x015a:005b
  015a:003f  MOV BX,AX
  015a:0041  MOV AX,word ptr [BP + 0xa]
  015a:0044  ADD word ptr ES:[BX + 0xa],AX
  015a:0048  MOV AX,word ptr [BP + 0x8]
  015a:004b  ADD word ptr ES:[BX + 0xc],AX
  015a:004f  LES BX,[BP + 0xc]
  015a:0052  PUSH ES
  015a:0053  PUSH BX
  015a:0054  LES BX,[BP + -0x4]
  015a:0057  PUSH ES
  015a:0058  PUSH BX
  015a:0059  JMP 0x015a:0027
  015a:005b  MOV SP,BP
  015a:005d  POP BP
  015a:005e  POP DS
  015a:005f  RETF 0x8

DEFR02_11_MAR_84_0062:
  015a:0062  PUSH DS
  015a:0063  MOV DS,word ptr CS:[0x0]
  015a:0068  PUSH BP
  015a:0069  MOV BP,SP
  015a:006b  SUB SP,0x8
  015a:006e  CMP word ptr [BP + 0xa],0x0
  015a:0072  JNZ 0x015a:007a
  015a:0074  CMP word ptr [BP + 0x8],0x0
  015a:0078  JZ 0x015a:00e2
  015a:007a  MOV AX,word ptr [BP + 0xc]
  015a:007d  OR AX,AX
  015a:007f  JZ 0x015a:00e2
  015a:0081  DEC AX
  015a:0082  MOV word ptr [BP + 0xc],AX
  015a:0085  SHL AX,0x1
  015a:0087  SHL AX,0x1
  015a:0089  LES BX,[BP + 0xe]
  015a:008c  MOV SI,AX
  015a:008e  LES BX,ES:[BX + SI]
  015a:0091  MOV word ptr [BP + -0x4],BX
  015a:0094  MOV word ptr [BP + -0x2],ES
  015a:0097  MOV AX,word ptr [BP + 0xa]
  015a:009a  ADD word ptr ES:[BX + 0x8],AX
  015a:009e  MOV AX,word ptr [BP + 0x8]
  015a:00a1  ADD word ptr ES:[BX + 0xa],AX
  015a:00a5  PUSH ES
  015a:00a6  PUSH BX
  015a:00a7  MOV AX,0x0
  015a:00aa  MOV DX,AX
  015a:00ac  PUSH DX
  015a:00ad  PUSH AX
  015a:00ae  MOV AL,0xff
  015a:00b0  PUSH AX
  015a:00b1  PUSH AX
  015a:00b2  CALLF 0x0130:0002
  015a:00b7  MOV word ptr [BP + -0x8],BX
  015a:00ba  MOV word ptr [BP + -0x6],ES
  015a:00bd  LES AX,[BP + -0x8]
  015a:00c0  MOV DI,ES
  015a:00c2  OR DI,AX
  015a:00c4  JZ 0x015a:007a
  015a:00c6  MOV BX,AX
  015a:00c8  MOV AX,word ptr [BP + 0xa]
  015a:00cb  ADD word ptr ES:[BX + 0xa],AX
  015a:00cf  MOV AX,word ptr [BP + 0x8]
  015a:00d2  ADD word ptr ES:[BX + 0xc],AX
  015a:00d6  LES BX,[BP + -0x4]
  015a:00d9  PUSH ES
  015a:00da  PUSH BX
  015a:00db  LES BX,[BP + -0x8]
  015a:00de  PUSH ES
  015a:00df  PUSH BX
  015a:00e0  JMP 0x015a:00ae
  015a:00e2  MOV SP,BP
  015a:00e4  POP BP
  015a:00e5  POP DS
  015a:00e6  RETF 0xa
