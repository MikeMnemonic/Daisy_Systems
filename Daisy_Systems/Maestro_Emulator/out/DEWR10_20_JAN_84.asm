
DEWR10_20_JAN_84_0002:
  01e0:0002  PUSH DS
  01e0:0003  MOV DS,word ptr CS:[0x0]
  01e0:0008  PUSH BP
  01e0:0009  MOV BP,SP
  01e0:000b  MOV BL,byte ptr [BP + 0xa]
  01e0:000e  MOV BH,0x0
  01e0:0010  SHL BX,0x1
  01e0:0012  JMP word ptr CS:[BX + 0x17]
  01e0:001f  MOV BL,byte ptr [BP + 0x8]
  01e0:0022  MOV BH,0x0
  01e0:0024  SHL BX,0x1
  01e0:0026  JMP word ptr CS:[BX + 0x2b]
  01e0:0033  MOV BL,byte ptr [BP + 0x8]
  01e0:0036  MOV BH,0x0
  01e0:0038  SHL BX,0x1
  01e0:003a  JMP word ptr CS:[BX + 0x3f]
  01e0:0047  MOV AL,0x3
  01e0:0049  JMP 0x01e0:0085
  01e0:004b  MOV BL,byte ptr [BP + 0x8]
  01e0:004e  MOV BH,0x0
  01e0:0050  SHL BX,0x1
  01e0:0052  JMP word ptr CS:[BX + 0x57]
  01e0:005f  MOV AL,0x9
  01e0:0061  JMP 0x01e0:0085
  01e0:0063  MOV AL,0xf
  01e0:0065  JMP 0x01e0:0085
  01e0:0067  MOV BL,byte ptr [BP + 0x8]
  01e0:006a  MOV BH,0x0
  01e0:006c  SHL BX,0x1
  01e0:006e  JMP word ptr CS:[BX + 0x73]
  01e0:007b  MOV AL,0xc
  01e0:007d  JMP 0x01e0:0085
  01e0:007f  MOV AL,0x15
  01e0:0081  JMP 0x01e0:0085
  01e0:0083  MOV AL,0x6
  01e0:0085  POP BP
  01e0:0086  POP DS
  01e0:0087  RETF 0x4
