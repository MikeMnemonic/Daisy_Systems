
DEOB03_12_JUL_83_0002:
  0190:0002  PUSH DS
  0190:0003  MOV DS,word ptr CS:[0x0]
  0190:0008  PUSH BP
  0190:0009  MOV BP,SP
  0190:000b  MOV AL,0x1
  0190:000d  LES BX,[BP + 0x8]
  0190:0010  MOV byte ptr ES:[BX],AL
  0190:0013  MOV word ptr ES:[BX + 0x1],0x16
  0190:0019  MOV byte ptr ES:[BX + 0x3],AL
  0190:001d  MOV byte ptr ES:[BX + 0x4],0x0
  0190:0022  MOV word ptr ES:[BX + 0x5],0x2
  0190:0028  PUSH ES
  0190:0029  PUSH BX
  0190:002a  PUSH word ptr [BP + 0xc]
  0190:002d  CALLF 0x0192:0002
  0190:0032  LES BX,[BP + 0x8]
  0190:0035  MOV word ptr ES:[BX + 0x7],AX
  0190:0039  MOV byte ptr ES:[BX + 0x9],0x0
  0190:003e  MOV byte ptr ES:[BX + 0xe],0x2
  0190:0043  MOV word ptr ES:[BX + 0xf],0x8
  0190:0049  MOV AL,byte ptr [BP + 0xe]
  0190:004c  MOV byte ptr ES:[BX + 0x15],AL
  0190:0050  PUSH ES
  0190:0051  LES SI,[BP + 0x10]
  0190:0054  MOV AX,word ptr ES:[SI]
  0190:0057  POP ES
  0190:0058  MOV word ptr ES:[BX + 0xa],AX
  0190:005c  PUSH ES
  0190:005d  LES SI,[BP + 0x10]
  0190:0060  MOV AX,word ptr ES:[SI + 0x2]
  0190:0064  POP ES
  0190:0065  MOV word ptr ES:[BX + 0xc],AX
  0190:0069  PUSH ES
  0190:006a  LES SI,[BP + 0x10]
  0190:006d  MOV AX,word ptr ES:[SI + 0x4]
  0190:0071  POP ES
  0190:0072  MOV word ptr ES:[BX + 0x13],AX
  0190:0076  PUSH ES
  0190:0077  LES SI,[BP + 0x10]
  0190:007a  MOV AX,word ptr ES:[SI + 0x6]
  0190:007e  POP ES
  0190:007f  MOV word ptr ES:[BX + 0x11],AX
  0190:0083  POP BP
  0190:0084  POP DS
  0190:0085  RETF 0xc
