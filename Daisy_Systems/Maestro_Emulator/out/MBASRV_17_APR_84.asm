
FUN_00e4_0002:
  00e4:0002  PUSH BP
  00e4:0003  MOV BP,SP
  00e4:0005  LES BX,[BP + 0x8]
  00e4:0008  LES AX,ES:[BX + 0x28]
  00e4:000c  MOV [0x0],AX
  00e4:000f  MOV word ptr [0x2],ES
  00e4:0013  LES BX,[BP + 0x8]
  00e4:0016  LES BX,ES:[BX + 0x2c]
  00e4:001a  MOV word ptr [0x4],BX
  00e4:001e  MOV word ptr [0x6],ES
  00e4:0022  CMP byte ptr ES:[BX + 0x6],0xff
  00e4:0027  JNZ 0x00e4:003a
  00e4:0029  LES AX,[BP + 0x4]
  00e4:002c  MOV DI,ES
  00e4:002e  OR DI,AX
  00e4:0030  JZ 0x00e4:003a
  00e4:0032  MOV BX,AX
  00e4:0034  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:0038  JMP 0x00e4:0066
  00e4:003a  LES BX,[0x4]
  00e4:003e  CMP byte ptr ES:[BX + 0x2],0x0
  00e4:0043  JNZ 0x00e4:004c
  00e4:0045  MOV byte ptr [0x14c],0x0
  00e4:004a  JMP 0x00e4:0069
  00e4:004c  LES BX,[0x4]
  00e4:0050  CMP byte ptr ES:[BX + 0x2],0x1
  00e4:0055  JNZ 0x00e4:005e
  00e4:0057  MOV byte ptr [0x14c],0xff
  00e4:005c  JMP 0x00e4:0069
  00e4:005e  LES BX,[0x0]
  00e4:0062  MOV AL,byte ptr ES:[BX + 0xe]
  00e4:0066  MOV [0x14c],AL
  00e4:0069  CMP byte ptr [0x14c],0x0
  00e4:006e  JNZ 0x00e4:00ac
  00e4:0070  LES BX,[0x0]
  00e4:0074  CMP byte ptr ES:[BX + 0xd],0xff
  00e4:0079  JNZ 0x00e4:00a8
  00e4:007b  LES BX,[BP + 0x8]
  00e4:007e  LES BX,ES:[BX + 0x18]
  00e4:0082  MOV word ptr [0x8],BX
  00e4:0086  MOV word ptr [0xa],ES
  00e4:008a  LES BX,ES:[BX]
  00e4:008d  PUSH ES
  00e4:008e  PUSH BX
  00e4:008f  MOV AL,0x0
  00e4:0091  PUSH AX
  00e4:0092  CALLF 0x01f5:003f
  00e4:0097  MOV [0xc],AX
  00e4:009a  CMP AX,0x2
  00e4:009d  JL 0x00e4:00a8
  00e4:009f  LES BX,[0x0]
  00e4:00a3  MOV byte ptr ES:[BX + 0xe],0x0
  00e4:00a8  MOV AL,0x0
  00e4:00aa  JMP 0x00e4:00ae
  00e4:00ac  MOV AL,0xff
  00e4:00ae  POP BP
  00e4:00af  RET 0x8

FUN_00e4_00b2:
  00e4:00b2  PUSH BP
  00e4:00b3  MOV BP,SP
  00e4:00b5  LES BX,[BP + 0x8]
  00e4:00b8  LES AX,ES:[BX + 0x28]
  00e4:00bc  MOV [0x1e],AX
  00e4:00bf  MOV word ptr [0x20],ES
  00e4:00c3  LES BX,[BP + 0x8]
  00e4:00c6  LES AX,ES:[BX + 0x2c]
  00e4:00ca  MOV [0x22],AX
  00e4:00cd  MOV word ptr [0x24],ES
  00e4:00d1  LES BX,[BP + 0x8]
  00e4:00d4  PUSH ES
  00e4:00d5  PUSH BX
  00e4:00d6  LES BX,[BP + 0x4]
  00e4:00d9  PUSH word ptr ES:[BX]
  00e4:00dc  PUSH word ptr ES:[BX + 0x2]
  00e4:00e0  MOV AX,0xe
  00e4:00e3  PUSH DS
  00e4:00e4  PUSH AX
  00e4:00e5  MOV AX,0x14d
  00e4:00e8  PUSH DS
  00e4:00e9  PUSH AX
  00e4:00ea  MOV AX,0x12
  00e4:00ed  PUSH DS
  00e4:00ee  PUSH AX
  00e4:00ef  CALLF 0x00de:011b
  00e4:00f4  MOV [0x26],AX
  00e4:00f7  CMP AX,-0x1
  00e4:00fa  JLE 0x00e4:0169
  00e4:00fc  CMP byte ptr [0x14d],0x0
  00e4:0101  JZ 0x00e4:010c
  00e4:0103  MOV AX,[0x14]
  00e4:0106  OR AX,word ptr [0x12]
  00e4:010a  JNZ 0x00e4:0119
  00e4:010c  LES BX,[0x22]
  00e4:0110  CMP byte ptr ES:[BX],0x0
  00e4:0114  JNZ 0x00e4:0119
  00e4:0116  JMP 0x00e4:0331
  00e4:0119  LES BX,[BP + 0x4]
  00e4:011c  MOV AX,word ptr ES:[BX]
  00e4:011f  MOV CX,0xffff
  00e4:0122  CMP AX,CX
  00e4:0124  JZ 0x00e4:013f
  00e4:0126  MOV DX,word ptr ES:[BX + 0x2]
  00e4:012a  CMP DX,CX
  00e4:012c  JZ 0x00e4:013f
  00e4:012e  LES SI,[0x1e]
  00e4:0132  MOV word ptr ES:[SI + 0x4],AX
  00e4:0136  MOV word ptr ES:[SI + 0x6],DX
  00e4:013a  MOV byte ptr ES:[SI + 0x9],0x0
  00e4:013f  LES BX,[BP + 0x8]
  00e4:0142  PUSH ES
  00e4:0143  PUSH BX
  00e4:0144  LES BX,[0x1e]
  00e4:0148  PUSH word ptr ES:[BX]
  00e4:014b  PUSH word ptr ES:[BX + 0x2]
  00e4:014f  MOV AX,0x16
  00e4:0152  PUSH DS
  00e4:0153  PUSH AX
  00e4:0154  MOV AX,0x14e
  00e4:0157  PUSH DS
  00e4:0158  PUSH AX
  00e4:0159  MOV AX,0x1a
  00e4:015c  PUSH DS
  00e4:015d  PUSH AX
  00e4:015e  CALLF 0x00de:011b
  00e4:0163  MOV [0x26],AX
  00e4:0166  CMP AX,-0x1
  00e4:0169  JLE 0x00e4:01ea
  00e4:016b  LES BX,[BP + 0x8]
  00e4:016e  PUSH ES
  00e4:016f  PUSH BX
  00e4:0170  PUSH word ptr [0x14e]
  00e4:0174  LES BX,[0x1a]
  00e4:0178  PUSH ES
  00e4:0179  PUSH BX
  00e4:017a  CALLF 0x00e0:0532
  00e4:017f  LES BX,[0x1e]
  00e4:0183  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:0187  OR AL,AL
  00e4:0189  JZ 0x00e4:01c1
  00e4:018b  LES BX,[0x16]
  00e4:018f  PUSH ES
  00e4:0190  PUSH BX
  00e4:0191  PUSH AX
  00e4:0192  PUSH word ptr [0x14e]
  00e4:0196  MOV AX,0x14e
  00e4:0199  PUSH DS
  00e4:019a  PUSH AX
  00e4:019b  MOV AX,0x1a
  00e4:019e  PUSH DS
  00e4:019f  PUSH AX
  00e4:01a0  CALLF 0x00de:0808
  00e4:01a5  MOV [0x26],AX
  00e4:01a8  CMP AX,-0x1
  00e4:01ab  JLE 0x00e4:01ea
  00e4:01ad  LES BX,[BP + 0x8]
  00e4:01b0  PUSH ES
  00e4:01b1  PUSH BX
  00e4:01b2  PUSH word ptr [0x14e]
  00e4:01b6  LES BX,[0x1a]
  00e4:01ba  PUSH ES
  00e4:01bb  PUSH BX
  00e4:01bc  CALLF 0x00e0:0532
  00e4:01c1  LES BX,[0x1e]
  00e4:01c5  CMP byte ptr ES:[BX + 0xf],0x0
  00e4:01ca  JNZ 0x00e4:0203
  00e4:01cc  MOV AX,[0x18]
  00e4:01cf  OR AX,word ptr [0x16]
  00e4:01d3  JZ 0x00e4:0203
  00e4:01d5  LES BX,[BP + 0x8]
  00e4:01d8  PUSH ES
  00e4:01d9  PUSH BX
  00e4:01da  MOV AX,0x150
  00e4:01dd  PUSH DS
  00e4:01de  PUSH AX
  00e4:01df  CALLF 0x00e4:1016
  00e4:01e4  MOV [0x26],AX
  00e4:01e7  CMP AX,-0x1
  00e4:01ea  JG 0x00e4:01ef
  00e4:01ec  JMP 0x00e4:0334
  00e4:01ef  MOV AL,[0x150]
  00e4:01f2  LES BX,[0x16]
  00e4:01f6  MOV byte ptr ES:[BX + 0x9],AL
  00e4:01fa  LES BX,[0x1e]
  00e4:01fe  MOV byte ptr ES:[BX + 0xf],0xff
  00e4:0203  LES BX,[0x22]
  00e4:0207  CMP byte ptr ES:[BX + 0x3],0xff
  00e4:020c  JNZ 0x00e4:0260
  00e4:020e  LES BX,[BP + 0x8]
  00e4:0211  PUSH ES
  00e4:0212  PUSH BX
  00e4:0213  LES BX,[0xe]
  00e4:0217  PUSH ES
  00e4:0218  PUSH BX
  00e4:0219  CALL 0x00e4:0002
  00e4:021c  MOV [0x14f],AL
  00e4:021f  CMP AL,0xff
  00e4:0221  JZ 0x00e4:0226
  00e4:0223  JMP 0x00e4:030a
  00e4:0226  LES BX,[0x1e]
  00e4:022a  MOV byte ptr ES:[BX + 0xf],0x0
  00e4:022f  PUSH ES
  00e4:0230  LES SI,[BP + 0x4]
  00e4:0233  MOV AX,word ptr ES:[SI]
  00e4:0236  POP ES
  00e4:0237  CMP AX,word ptr ES:[BX]
  00e4:023a  JNZ 0x00e4:0249
  00e4:023c  PUSH ES
  00e4:023d  LES SI,[BP + 0x4]
  00e4:0240  MOV AX,word ptr ES:[SI + 0x2]
  00e4:0244  POP ES
  00e4:0245  CMP AX,word ptr ES:[BX + 0x2]
  00e4:0249  JNZ 0x00e4:02bd
  00e4:024b  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:024f  MOV byte ptr ES:[BX + 0x9],AL
  00e4:0253  LES BX,[BP + 0x8]
  00e4:0256  PUSH ES
  00e4:0257  PUSH BX
  00e4:0258  CALL 0x00e4:0d1a
  00e4:025b  MOV [0x26],AX
  00e4:025e  JMP 0x00e4:02b6
  00e4:0260  LES BX,[BP + 0x4]
  00e4:0263  MOV AX,word ptr ES:[BX]
  00e4:0266  LES SI,[0x1e]
  00e4:026a  CMP AX,word ptr ES:[SI]
  00e4:026d  JNZ 0x00e4:02bd
  00e4:026f  PUSH ES
  00e4:0270  LES BX,[BP + 0x4]
  00e4:0273  MOV AX,word ptr ES:[BX + 0x2]
  00e4:0277  POP ES
  00e4:0278  CMP AX,word ptr ES:[SI + 0x2]
  00e4:027c  JNZ 0x00e4:02bd
  00e4:027e  MOV BX,SI
  00e4:0280  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:0284  MOV byte ptr ES:[BX + 0x9],AL
  00e4:0288  LES BX,[0x22]
  00e4:028c  CMP byte ptr ES:[BX + 0x2],0x0
  00e4:0291  JNZ 0x00e4:029d
  00e4:0293  LES BX,[BP + 0x8]
  00e4:0296  PUSH ES
  00e4:0297  PUSH BX
  00e4:0298  CALL 0x00e4:0f20
  00e4:029b  JMP 0x00e4:02b0
  00e4:029d  LES BX,[0x22]
  00e4:02a1  CMP byte ptr ES:[BX + 0x2],0x1
  00e4:02a6  JNZ 0x00e4:02b3
  00e4:02a8  LES BX,[BP + 0x8]
  00e4:02ab  PUSH ES
  00e4:02ac  PUSH BX
  00e4:02ad  CALL 0x00e4:0d1a
  00e4:02b0  MOV [0x26],AX
  00e4:02b3  MOV AX,[0x26]
  00e4:02b6  CMP AX,-0x1
  00e4:02b9  JG 0x00e4:030a
  00e4:02bb  JMP 0x00e4:0334
  00e4:02bd  LES BX,[BP + 0x8]
  00e4:02c0  PUSH ES
  00e4:02c1  PUSH BX
  00e4:02c2  LES BX,[BP + 0x4]
  00e4:02c5  PUSH word ptr ES:[BX]
  00e4:02c8  PUSH word ptr ES:[BX + 0x2]
  00e4:02cc  LES BX,[0xe]
  00e4:02d0  PUSH ES
  00e4:02d1  PUSH BX
  00e4:02d2  PUSH word ptr [0x14d]
  00e4:02d6  LES BX,[0x12]
  00e4:02da  PUSH ES
  00e4:02db  PUSH BX
  00e4:02dc  CALLF 0x00e2:07fb
  00e4:02e1  MOV [0x26],AX
  00e4:02e4  CMP AX,-0x1
  00e4:02e7  JLE 0x00e4:0334
  00e4:02e9  LES BX,[0x1e]
  00e4:02ed  MOV byte ptr ES:[BX + 0x8],0x0
  00e4:02f2  PUSH ES
  00e4:02f3  LES SI,[BP + 0x4]
  00e4:02f6  MOV AX,word ptr ES:[SI]
  00e4:02f9  POP ES
  00e4:02fa  MOV word ptr ES:[BX],AX
  00e4:02fd  PUSH ES
  00e4:02fe  LES SI,[BP + 0x4]
  00e4:0301  MOV AX,word ptr ES:[SI + 0x2]
  00e4:0305  POP ES
  00e4:0306  MOV word ptr ES:[BX + 0x2],AX
  00e4:030a  LES BX,[BP + 0x8]
  00e4:030d  PUSH ES
  00e4:030e  PUSH BX
  00e4:030f  PUSH word ptr [0x14d]
  00e4:0313  LES BX,[0x12]
  00e4:0317  PUSH ES
  00e4:0318  PUSH BX
  00e4:0319  CALLF 0x00e0:0562
  00e4:031e  CMP byte ptr [0x14f],0xff
  00e4:0323  JNZ 0x00e4:0331
  00e4:0325  LES BX,[BP + 0x8]
  00e4:0328  PUSH ES
  00e4:0329  PUSH BX
  00e4:032a  CALLF 0x00e0:0592
  00e4:032f  JMP 0x00e4:0334
  00e4:0331  MOV AX,0x2
  00e4:0334  POP BP
  00e4:0335  RET 0x8

MBASRV_17_APR_84_0338:
  00e4:0338  PUSH DS
  00e4:0339  MOV DS,word ptr CS:[0x0]
  00e4:033e  PUSH BP
  00e4:033f  MOV BP,SP
  00e4:0341  MOV AX,word ptr [BP + 0xa]
  00e4:0344  OR AX,word ptr [BP + 0x8]
  00e4:0347  JNZ 0x00e4:034f
  00e4:0349  MOV AX,0x105
  00e4:034c  JMP 0x00e4:04b2
  00e4:034f  LES BX,[BP + 0x8]
  00e4:0352  LES BX,ES:[BX + 0x28]
  00e4:0356  MOV word ptr [0x28],BX
  00e4:035a  MOV word ptr [0x2a],ES
  00e4:035e  MOV AX,word ptr ES:[BX]
  00e4:0361  MOV [0x48],AX
  00e4:0364  MOV CX,word ptr ES:[BX + 0x2]
  00e4:0368  MOV word ptr [0x4a],CX
  00e4:036c  MOV DL,byte ptr ES:[BX + 0x8]
  00e4:0370  MOV byte ptr [0x151],DL
  00e4:0374  MOV DX,0xffff
  00e4:0377  CMP AX,DX
  00e4:0379  JNZ 0x00e4:0382
  00e4:037b  CMP CX,DX
  00e4:037d  JNZ 0x00e4:0382
  00e4:037f  JMP 0x00e4:04af
  00e4:0382  MOV AX,0xffff
  00e4:0385  LES BX,[0x28]
  00e4:0389  MOV word ptr ES:[BX],AX
  00e4:038c  MOV word ptr ES:[BX + 0x2],AX
  00e4:0390  MOV AL,0x0
  00e4:0392  MOV byte ptr ES:[BX + 0x8],AL
  00e4:0396  LES BX,[BP + 0x8]
  00e4:0399  LES CX,ES:[BX + 0x18]
  00e4:039d  MOV word ptr [0x30],CX
  00e4:03a1  MOV word ptr [0x32],ES
  00e4:03a5  MOV BX,CX
  00e4:03a7  LES BX,ES:[BX + 0x4]
  00e4:03ab  MOV word ptr [0x34],BX
  00e4:03af  MOV word ptr [0x36],ES
  00e4:03b3  MOV byte ptr ES:[BX + 0x8],AL
  00e4:03b7  LES BX,[BP + 0x8]
  00e4:03ba  PUSH ES
  00e4:03bb  PUSH BX
  00e4:03bc  MOV AX,0x152
  00e4:03bf  PUSH DS
  00e4:03c0  PUSH AX
  00e4:03c1  CALLF 0x00e4:1016
  00e4:03c6  MOV [0x4c],AX
  00e4:03c9  LES BX,[BP + 0x8]
  00e4:03cc  PUSH ES
  00e4:03cd  PUSH BX
  00e4:03ce  PUSH word ptr [0x48]
  00e4:03d2  PUSH word ptr [0x4a]
  00e4:03d6  MOV AX,0x38
  00e4:03d9  PUSH DS
  00e4:03da  PUSH AX
  00e4:03db  MOV AX,0x3c
  00e4:03de  PUSH DS
  00e4:03df  PUSH AX
  00e4:03e0  MOV AX,0x3e
  00e4:03e3  PUSH DS
  00e4:03e4  PUSH AX
  00e4:03e5  CALLF 0x00de:011b
  00e4:03ea  MOV [0x4c],AX
  00e4:03ed  CMP AX,-0x1
  00e4:03f0  JLE 0x00e4:0454
  00e4:03f2  LES BX,[BP + 0x8]
  00e4:03f5  PUSH ES
  00e4:03f6  PUSH BX
  00e4:03f7  PUSH word ptr [0x48]
  00e4:03fb  PUSH word ptr [0x4a]
  00e4:03ff  LES BX,[0x38]
  00e4:0403  PUSH ES
  00e4:0404  PUSH BX
  00e4:0405  PUSH word ptr [0x3c]
  00e4:0409  LES BX,[0x3e]
  00e4:040d  PUSH ES
  00e4:040e  PUSH BX
  00e4:040f  CALLF 0x00e2:07fb
  00e4:0414  MOV [0x4c],AX
  00e4:0417  CMP AX,-0x1
  00e4:041a  JLE 0x00e4:03f0
  00e4:041c  MOV AX,[0x48]
  00e4:041f  LES BX,[0x28]
  00e4:0423  MOV word ptr ES:[BX],AX
  00e4:0426  MOV AX,[0x4a]
  00e4:0429  MOV word ptr ES:[BX + 0x2],AX
  00e4:042d  MOV AL,[0x151]
  00e4:0430  OR AL,AL
  00e4:0432  JZ 0x00e4:0487
  00e4:0434  LES BX,[0x38]
  00e4:0438  PUSH ES
  00e4:0439  PUSH BX
  00e4:043a  PUSH AX
  00e4:043b  PUSH word ptr [0x3c]
  00e4:043f  MOV AX,0x42
  00e4:0442  PUSH DS
  00e4:0443  PUSH AX
  00e4:0444  MOV AX,0x44
  00e4:0447  PUSH DS
  00e4:0448  PUSH AX
  00e4:0449  CALLF 0x00de:0808
  00e4:044e  MOV [0x4c],AX
  00e4:0451  CMP AX,-0x1
  00e4:0454  JLE 0x00e4:04b2
  00e4:0456  LES BX,[BP + 0x8]
  00e4:0459  PUSH ES
  00e4:045a  PUSH BX
  00e4:045b  LES BX,[0x38]
  00e4:045f  PUSH ES
  00e4:0460  PUSH BX
  00e4:0461  PUSH word ptr [0x3c]
  00e4:0465  PUSH word ptr [0x42]
  00e4:0469  LES BX,[0x44]
  00e4:046d  PUSH ES
  00e4:046e  PUSH BX
  00e4:046f  CALLF 0x00e2:093a
  00e4:0474  MOV [0x4c],AX
  00e4:0477  CMP AX,-0x1
  00e4:047a  JLE 0x00e4:04b2
  00e4:047c  MOV AL,[0x151]
  00e4:047f  LES BX,[0x28]
  00e4:0483  MOV byte ptr ES:[BX + 0x8],AL
  00e4:0487  MOV AL,[0x152]
  00e4:048a  RCR AL,0x1
  00e4:048c  JNC 0x00e4:049b
  00e4:048e  LES BX,[0x30]
  00e4:0492  LES BX,ES:[BX]
  00e4:0495  PUSH ES
  00e4:0496  PUSH BX
  00e4:0497  MOV AL,0xff
  00e4:0499  JMP 0x00e4:04a6
  00e4:049b  LES BX,[0x30]
  00e4:049f  LES BX,ES:[BX]
  00e4:04a2  PUSH ES
  00e4:04a3  PUSH BX
  00e4:04a4  MOV AL,0x0
  00e4:04a6  PUSH AX
  00e4:04a7  CALLF 0x01f5:003f
  00e4:04ac  MOV [0x4c],AX
  00e4:04af  MOV AX,0x2
  00e4:04b2  POP BP
  00e4:04b3  POP DS
  00e4:04b4  RETF 0x4

MBASRV_17_APR_84_04b7:
  00e4:04b7  PUSH DS
  00e4:04b8  MOV DS,word ptr CS:[0x0]
  00e4:04bd  PUSH BP
  00e4:04be  MOV BP,SP
  00e4:04c0  MOV AX,word ptr [BP + 0x10]
  00e4:04c3  OR AX,word ptr [BP + 0xe]
  00e4:04c6  JNZ 0x00e4:04cd
  00e4:04c8  MOV AX,0x105
  00e4:04cb  JMP 0x00e4:04da
  00e4:04cd  LES BX,[BP + 0xe]
  00e4:04d0  CMP word ptr ES:[BX + 0x4],0x0
  00e4:04d5  JNZ 0x00e4:04dc
  00e4:04d7  MOV AX,0x10a
  00e4:04da  JMP 0x00e4:0559
  00e4:04dc  MOV AX,0xffff
  00e4:04df  MOV [0x4e],AX
  00e4:04e2  MOV [0x50],AX
  00e4:04e5  CMP byte ptr [BP + 0xc],0x0
  00e4:04e9  JNZ 0x00e4:04fc
  00e4:04eb  LES BX,[BP + 0xe]
  00e4:04ee  PUSH ES
  00e4:04ef  PUSH BX
  00e4:04f0  MOV AX,0x4e
  00e4:04f3  PUSH DS
  00e4:04f4  PUSH AX
  00e4:04f5  CALLF 0x00de:02f1
  00e4:04fa  JMP 0x00e4:054e
  00e4:04fc  CMP byte ptr [BP + 0xc],0x1
  00e4:0500  JNZ 0x00e4:0518
  00e4:0502  LES BX,[BP + 0xe]
  00e4:0505  PUSH ES
  00e4:0506  PUSH BX
  00e4:0507  LES BX,[BP + 0x8]
  00e4:050a  PUSH ES
  00e4:050b  PUSH BX
  00e4:050c  MOV AX,0x4e
  00e4:050f  PUSH DS
  00e4:0510  PUSH AX
  00e4:0511  CALLF 0x00de:0393
  00e4:0516  JMP 0x00e4:054e
  00e4:0518  CMP byte ptr [BP + 0xc],0x2
  00e4:051c  JNZ 0x00e4:0534
  00e4:051e  LES BX,[BP + 0xe]
  00e4:0521  PUSH ES
  00e4:0522  PUSH BX
  00e4:0523  LES BX,[BP + 0x8]
  00e4:0526  PUSH ES
  00e4:0527  PUSH BX
  00e4:0528  MOV AX,0x4e
  00e4:052b  PUSH DS
  00e4:052c  PUSH AX
  00e4:052d  CALLF 0x00de:044b
  00e4:0532  JMP 0x00e4:054e
  00e4:0534  CMP byte ptr [BP + 0xc],0x3
  00e4:0538  JNZ 0x00e4:055b
  00e4:053a  LES BX,[BP + 0xe]
  00e4:053d  PUSH ES
  00e4:053e  PUSH BX
  00e4:053f  LES BX,[BP + 0x8]
  00e4:0542  PUSH ES
  00e4:0543  PUSH BX
  00e4:0544  MOV AX,0x4e
  00e4:0547  PUSH DS
  00e4:0548  PUSH AX
  00e4:0549  CALLF 0x00de:0540
  00e4:054e  MOV [0x56],AX
  00e4:0551  MOV AX,[0x56]
  00e4:0554  CMP AX,-0x1
  00e4:0557  JG 0x00e4:0560
  00e4:0559  JMP 0x00e4:0588
  00e4:055b  MOV AX,0x104
  00e4:055e  JMP 0x00e4:0588
  00e4:0560  LES BX,[BP + 0xe]
  00e4:0563  LES BX,ES:[BX + 0x28]
  00e4:0567  MOV word ptr [0x52],BX
  00e4:056b  MOV word ptr [0x54],ES
  00e4:056f  CMP byte ptr ES:[BX + 0xc],0xff
  00e4:0574  JNZ 0x00e4:057b
  00e4:0576  MOV AX,0x2
  00e4:0579  JMP 0x00e4:0588
  00e4:057b  LES BX,[BP + 0xe]
  00e4:057e  PUSH ES
  00e4:057f  PUSH BX
  00e4:0580  MOV AX,0x4e
  00e4:0583  PUSH DS
  00e4:0584  PUSH AX
  00e4:0585  CALL 0x00e4:00b2
  00e4:0588  POP BP
  00e4:0589  POP DS
  00e4:058a  RETF 0xa

FUN_00e4_058d:
  00e4:058d  PUSH BP
  00e4:058e  MOV BP,SP
  00e4:0590  LES BX,[BP + 0x14]
  00e4:0593  LES AX,ES:[BX + 0x28]
  00e4:0597  MOV [0x60],AX
  00e4:059a  MOV word ptr [0x62],ES
  00e4:059e  LES BX,[BP + 0x14]
  00e4:05a1  LES AX,ES:[BX + 0x2c]
  00e4:05a5  MOV [0x64],AX
  00e4:05a8  MOV word ptr [0x66],ES
  00e4:05ac  LES BX,[0x60]
  00e4:05b0  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:05b4  OR AL,AL
  00e4:05b6  JZ 0x00e4:05ec
  00e4:05b8  LES BX,[BP + 0x10]
  00e4:05bb  PUSH ES
  00e4:05bc  PUSH BX
  00e4:05bd  PUSH AX
  00e4:05be  PUSH word ptr [BP + 0xe]
  00e4:05c1  MOV AX,0x153
  00e4:05c4  PUSH DS
  00e4:05c5  PUSH AX
  00e4:05c6  MOV AX,0x5c
  00e4:05c9  PUSH DS
  00e4:05ca  PUSH AX
  00e4:05cb  CALLF 0x00de:0808
  00e4:05d0  MOV [0x68],AX
  00e4:05d3  CMP AX,-0x1
  00e4:05d6  JLE 0x00e4:0628
  00e4:05d8  LES BX,[BP + 0x14]
  00e4:05db  PUSH ES
  00e4:05dc  PUSH BX
  00e4:05dd  PUSH word ptr [0x153]
  00e4:05e1  LES BX,[0x5c]
  00e4:05e5  PUSH ES
  00e4:05e6  PUSH BX
  00e4:05e7  CALLF 0x00e0:0532
  00e4:05ec  CMP byte ptr [BP + 0x4],0x0
  00e4:05f0  JZ 0x00e4:0608
  00e4:05f2  LES BX,[0x64]
  00e4:05f6  CMP byte ptr ES:[BX + 0x3],0x0
  00e4:05fb  JZ 0x00e4:0608
  00e4:05fd  LES BX,[0x60]
  00e4:0601  CMP byte ptr ES:[BX + 0xe],0xff
  00e4:0606  JNZ 0x00e4:0635
  00e4:0608  LES BX,[BP + 0x14]
  00e4:060b  PUSH ES
  00e4:060c  PUSH BX
  00e4:060d  LES BX,[BP + 0x10]
  00e4:0610  PUSH ES
  00e4:0611  PUSH BX
  00e4:0612  PUSH word ptr [BP + 0xe]
  00e4:0615  PUSH word ptr [BP + 0xc]
  00e4:0618  LES BX,[BP + 0x8]
  00e4:061b  PUSH ES
  00e4:061c  PUSH BX
  00e4:061d  CALLF 0x00e2:093a
  00e4:0622  MOV [0x68],AX
  00e4:0625  CMP AX,-0x1
  00e4:0628  JLE 0x00e4:066c
  00e4:062a  MOV AL,byte ptr [BP + 0x6]
  00e4:062d  LES BX,[0x60]
  00e4:0631  MOV byte ptr ES:[BX + 0x8],AL
  00e4:0635  LES BX,[BP + 0x14]
  00e4:0638  PUSH ES
  00e4:0639  PUSH BX
  00e4:063a  PUSH word ptr [BP + 0xc]
  00e4:063d  LES BX,[BP + 0x8]
  00e4:0640  PUSH ES
  00e4:0641  PUSH BX
  00e4:0642  CALLF 0x00e0:0562
  00e4:0647  LES BX,[0x64]
  00e4:064b  CMP byte ptr ES:[BX + 0x3],0x0
  00e4:0650  JZ 0x00e4:065d
  00e4:0652  LES BX,[0x60]
  00e4:0656  CMP byte ptr ES:[BX + 0xe],0xff
  00e4:065b  JNZ 0x00e4:0669
  00e4:065d  LES BX,[BP + 0x14]
  00e4:0660  PUSH ES
  00e4:0661  PUSH BX
  00e4:0662  CALLF 0x00e0:0592
  00e4:0667  JMP 0x00e4:066c
  00e4:0669  MOV AX,0x2
  00e4:066c  POP BP
  00e4:066d  RET 0x14

MBASRV_17_APR_84_078c:
  00e4:078c  PUSH DS
  00e4:078d  MOV DS,word ptr CS:[0x0]
  00e4:0792  PUSH BP
  00e4:0793  MOV BP,SP
  00e4:0795  MOV AX,word ptr [BP + 0x14]
  00e4:0798  OR AX,word ptr [BP + 0x12]
  00e4:079b  JNZ 0x00e4:07a2
  00e4:079d  MOV AX,0x105
  00e4:07a0  JMP 0x00e4:07af
  00e4:07a2  LES BX,[BP + 0x12]
  00e4:07a5  CMP word ptr ES:[BX + 0x4],0x0
  00e4:07aa  JNZ 0x00e4:07b2
  00e4:07ac  MOV AX,0x10a
  00e4:07af  JMP 0x00e4:0927
  00e4:07b2  LES BX,[BP + 0x12]
  00e4:07b5  LES AX,ES:[BX + 0x28]
  00e4:07b9  MOV [0x88],AX
  00e4:07bc  MOV word ptr [0x8a],ES
  00e4:07c0  LES BX,[BP + 0x8]
  00e4:07c3  MOV byte ptr ES:[BX],0x0
  00e4:07c7  MOV AX,0x0
  00e4:07ca  MOV DX,AX
  00e4:07cc  MOV [0x78],AX
  00e4:07cf  MOV word ptr [0x7a],DX
  00e4:07d3  LES BX,[BP + 0x12]
  00e4:07d6  PUSH ES
  00e4:07d7  PUSH BX
  00e4:07d8  LES BX,[0x88]
  00e4:07dc  PUSH word ptr ES:[BX + 0x4]
  00e4:07e0  PUSH word ptr ES:[BX + 0x6]
  00e4:07e4  MOV AX,0x78
  00e4:07e7  PUSH DS
  00e4:07e8  PUSH AX
  00e4:07e9  MOV AX,0x159
  00e4:07ec  PUSH DS
  00e4:07ed  PUSH AX
  00e4:07ee  MOV AX,0x84
  00e4:07f1  PUSH DS
  00e4:07f2  PUSH AX
  00e4:07f3  CALLF 0x00de:011b
  00e4:07f8  MOV [0x8c],AX
  00e4:07fb  CMP AX,-0x1
  00e4:07fe  JLE 0x00e4:07af
  00e4:0800  MOV AX,[0x7a]
  00e4:0803  OR AX,word ptr [0x78]
  00e4:0807  JZ 0x00e4:0812
  00e4:0809  LES BX,[0x78]
  00e4:080d  CMP byte ptr ES:[BX + 0x4],0x0
  00e4:0812  JNZ 0x00e4:0817
  00e4:0814  JMP 0x00e4:08d6
  00e4:0817  MOV AL,[0x159]
  00e4:081a  MOV AH,0x0
  00e4:081c  SHL AX,0x1
  00e4:081e  SHL AX,0x1
  00e4:0820  LES BX,[0x84]
  00e4:0824  MOV SI,AX
  00e4:0826  LEA AX,[BX + SI]
  00e4:0828  MOV [0x7c],AX
  00e4:082b  MOV word ptr [0x7e],ES
  00e4:082f  MOV byte ptr [0x156],0x0
  00e4:0834  LES BX,[0x78]
  00e4:0838  MOV AL,[0x156]
  00e4:083b  CMP byte ptr ES:[BX + 0x4],AL
  00e4:083f  JA 0x00e4:0844
  00e4:0841  JMP 0x00e4:0924
  00e4:0844  LES BX,[0x7c]
  00e4:0848  MOV CL,byte ptr ES:[BX]
  00e4:084b  MOV byte ptr [0x157],CL
  00e4:084f  LEA DX,[BX + 0x1]
  00e4:0852  MOV word ptr [0x80],DX
  00e4:0856  MOV word ptr [0x82],ES
  00e4:085a  MOV CH,0x0
  00e4:085c  MOV SI,CX
  00e4:085e  LES BX,[0x7c]
  00e4:0862  MOV DL,byte ptr ES:[BX + SI + 0x1]
  00e4:0866  MOV byte ptr [0x158],DL
  00e4:086a  LEA DX,[BX + SI + 0x2]
  00e4:086d  MOV word ptr [0x84],DX
  00e4:0871  MOV word ptr [0x86],ES
  00e4:0875  CMP byte ptr [BP + 0xc],CL
  00e4:0878  JNZ 0x00e4:0897
  00e4:087a  LES SI,[BP + 0xe]
  00e4:087d  PUSH ES
  00e4:087e  LES DI,[0x80]
  00e4:0882  PUSH DS
  00e4:0883  MOV DS,word ptr [BP + -0x2]
  00e4:0886  CLD
  00e4:0887  MOV DX,CX
  00e4:0889  JCXZ 0x00e4:0891
  00e4:088b  CMPSB.REPE ES:DI,SI
  00e4:088d  JZ 0x00e4:0887
  00e4:088f  SUB DX,CX
  00e4:0891  DEC DX
  00e4:0892  POP DS
  00e4:0893  CMP DX,-0x1
  00e4:0896  POP CX
  00e4:0897  JNZ 0x00e4:0905
  00e4:0899  MOV CL,0xff
  00e4:089b  LES BX,[BP + 0x8]
  00e4:089e  MOV byte ptr ES:[BX],CL
  00e4:08a1  INC AL
  00e4:08a3  LES BX,[0x88]
  00e4:08a7  MOV byte ptr ES:[BX + 0x9],AL
  00e4:08ab  CMP byte ptr ES:[BX + 0xc],CL
  00e4:08af  JZ 0x00e4:08d6
  00e4:08b1  LES BX,[0x88]
  00e4:08b5  MOV AX,word ptr ES:[BX + 0x4]
  00e4:08b9  CMP AX,word ptr ES:[BX]
  00e4:08bc  JNZ 0x00e4:08d6
  00e4:08be  MOV AX,word ptr ES:[BX + 0x6]
  00e4:08c2  CMP AX,word ptr ES:[BX + 0x2]
  00e4:08c6  JNZ 0x00e4:08d6
  00e4:08c8  LES BX,[0x88]
  00e4:08cc  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:08d0  CMP AL,byte ptr ES:[BX + 0x8]
  00e4:08d4  JNZ 0x00e4:08db
  00e4:08d6  MOV AX,0x2
  00e4:08d9  JMP 0x00e4:0927
  00e4:08db  LES BX,[BP + 0x12]
  00e4:08de  PUSH ES
  00e4:08df  PUSH BX
  00e4:08e0  LES BX,[0x78]
  00e4:08e4  PUSH ES
  00e4:08e5  PUSH BX
  00e4:08e6  PUSH word ptr [0x159]
  00e4:08ea  PUSH word ptr [0x158]
  00e4:08ee  LES BX,[0x84]
  00e4:08f2  PUSH ES
  00e4:08f3  PUSH BX
  00e4:08f4  MOV AL,[0x156]
  00e4:08f7  INC AL
  00e4:08f9  PUSH AX
  00e4:08fa  MOV AL,0xff
  00e4:08fc  PUSH AX
  00e4:08fd  CALL 0x00e4:058d
  00e4:0900  MOV [0x8c],AX
  00e4:0903  JMP 0x00e4:0927
  00e4:0905  MOV AL,[0x158]
  00e4:0908  MOV AH,0x0
  00e4:090a  SHL AX,0x1
  00e4:090c  SHL AX,0x1
  00e4:090e  LES BX,[0x84]
  00e4:0912  MOV SI,AX
  00e4:0914  LEA AX,[BX + SI]
  00e4:0916  MOV [0x7c],AX
  00e4:0919  MOV word ptr [0x7e],ES
  00e4:091d  INC byte ptr [0x156]
  00e4:0921  JMP 0x00e4:0834
  00e4:0924  MOV AX,0x109
  00e4:0927  POP BP
  00e4:0928  POP DS
  00e4:0929  RETF 0xe

MBASRV_17_APR_84_092c:
  00e4:092c  PUSH DS
  00e4:092d  MOV DS,word ptr CS:[0x0]
  00e4:0932  PUSH BP
  00e4:0933  MOV BP,SP
  00e4:0935  MOV AX,word ptr [BP + 0x12]
  00e4:0938  OR AX,word ptr [BP + 0x10]
  00e4:093b  JNZ 0x00e4:0942
  00e4:093d  MOV AX,0x105
  00e4:0940  JMP 0x00e4:094f
  00e4:0942  LES BX,[BP + 0x10]
  00e4:0945  CMP word ptr ES:[BX + 0x4],0x0
  00e4:094a  JNZ 0x00e4:0952
  00e4:094c  MOV AX,0x10a
  00e4:094f  JMP 0x00e4:0a7c
  00e4:0952  LES BX,[BP + 0x10]
  00e4:0955  LES AX,ES:[BX + 0x28]
  00e4:0959  MOV [0x9a],AX
  00e4:095c  MOV word ptr [0x9c],ES
  00e4:0960  LES BX,[BP + 0x10]
  00e4:0963  LES AX,ES:[BX + 0x2c]
  00e4:0967  MOV [0x9e],AX
  00e4:096a  MOV word ptr [0xa0],ES
  00e4:096e  LES BX,[BP + 0x10]
  00e4:0971  LES BX,ES:[BX + 0x20]
  00e4:0975  PUSH ES
  00e4:0976  PUSH BX
  00e4:0977  PUSH word ptr [BP + 0xc]
  00e4:097a  LES BX,[BP + 0x8]
  00e4:097d  PUSH ES
  00e4:097e  PUSH BX
  00e4:097f  PUSH word ptr [BP + 0xe]
  00e4:0982  MOV AX,0x8e
  00e4:0985  PUSH DS
  00e4:0986  PUSH AX
  00e4:0987  CALLF 0x00e0:00a1
  00e4:098c  MOV [0xa2],AX
  00e4:098f  CMP AX,-0x1
  00e4:0992  JLE 0x00e4:094f
  00e4:0994  LES BX,[0x9e]
  00e4:0998  CMP byte ptr ES:[BX + 0x3],0xff
  00e4:099d  JNZ 0x00e4:09aa
  00e4:099f  LES BX,[0x9a]
  00e4:09a3  CMP byte ptr ES:[BX + 0xe],0x0
  00e4:09a8  JZ 0x00e4:0a25
  00e4:09aa  MOV AX,[0x90]
  00e4:09ad  OR AX,word ptr [0x8e]
  00e4:09b1  JZ 0x00e4:09a8
  00e4:09b3  LES BX,[BP + 0x10]
  00e4:09b6  PUSH ES
  00e4:09b7  PUSH BX
  00e4:09b8  LES BX,[0x9a]
  00e4:09bc  PUSH word ptr ES:[BX]
  00e4:09bf  PUSH word ptr ES:[BX + 0x2]
  00e4:09c3  MOV AX,0x96
  00e4:09c6  PUSH DS
  00e4:09c7  PUSH AX
  00e4:09c8  MOV AX,0x15a
  00e4:09cb  PUSH DS
  00e4:09cc  PUSH AX
  00e4:09cd  MOV AX,0x92
  00e4:09d0  PUSH DS
  00e4:09d1  PUSH AX
  00e4:09d2  CALLF 0x00de:011b
  00e4:09d7  MOV [0xa2],AX
  00e4:09da  CMP AX,-0x1
  00e4:09dd  JLE 0x00e4:0992
  00e4:09df  MOV AL,0x0
  00e4:09e1  LES BX,[0x8e]
  00e4:09e5  MOV byte ptr ES:[BX + 0x2],AL
  00e4:09e9  MOV DI,word ptr [0x98]
  00e4:09ed  OR DI,word ptr [0x96]
  00e4:09f1  JZ 0x00e4:09a8
  00e4:09f3  LES BX,[BP + 0x10]
  00e4:09f6  PUSH ES
  00e4:09f7  PUSH BX
  00e4:09f8  PUSH word ptr [BP + 0xc]
  00e4:09fb  PUSH word ptr [BP + 0xe]
  00e4:09fe  LES BX,[0x92]
  00e4:0a02  PUSH ES
  00e4:0a03  PUSH BX
  00e4:0a04  PUSH word ptr [0x15a]
  00e4:0a08  LES BX,[BP + 0x8]
  00e4:0a0b  PUSH ES
  00e4:0a0c  PUSH BX
  00e4:0a0d  PUSH AX
  00e4:0a0e  CALLF 0x00e2:097f
  00e4:0a13  MOV [0xa2],AX
  00e4:0a16  CMP AX,-0x1
  00e4:0a19  JLE 0x00e4:0a7c
  00e4:0a1b  LES BX,[0x9a]
  00e4:0a1f  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:0a23  OR AL,AL
  00e4:0a25  JZ 0x00e4:0a79
  00e4:0a27  MOV CL,byte ptr [0x15a]
  00e4:0a2b  MOV byte ptr [0x15b],CL
  00e4:0a2f  LES BX,[0x96]
  00e4:0a33  PUSH ES
  00e4:0a34  PUSH BX
  00e4:0a35  PUSH AX
  00e4:0a36  PUSH CX
  00e4:0a37  MOV AX,0x15a
  00e4:0a3a  PUSH DS
  00e4:0a3b  PUSH AX
  00e4:0a3c  MOV AX,0x92
  00e4:0a3f  PUSH DS
  00e4:0a40  PUSH AX
  00e4:0a41  CALLF 0x00de:0808
  00e4:0a46  MOV [0xa2],AX
  00e4:0a49  CMP AX,-0x1
  00e4:0a4c  JLE 0x00e4:0a7c
  00e4:0a4e  LES BX,[BP + 0x10]
  00e4:0a51  PUSH ES
  00e4:0a52  PUSH BX
  00e4:0a53  PUSH word ptr [BP + 0xc]
  00e4:0a56  PUSH word ptr [BP + 0xe]
  00e4:0a59  LES BX,[0x92]
  00e4:0a5d  PUSH ES
  00e4:0a5e  PUSH BX
  00e4:0a5f  PUSH word ptr [0x15a]
  00e4:0a63  LES BX,[BP + 0x8]
  00e4:0a66  PUSH ES
  00e4:0a67  PUSH BX
  00e4:0a68  PUSH word ptr [0x15b]
  00e4:0a6c  CALLF 0x00e2:097f
  00e4:0a71  MOV [0xa2],AX
  00e4:0a74  CMP AX,-0x1
  00e4:0a77  JLE 0x00e4:0a7c
  00e4:0a79  MOV AX,0x2
  00e4:0a7c  POP BP
  00e4:0a7d  POP DS
  00e4:0a7e  RETF 0xc

MBASRV_17_APR_84_0a81:
  00e4:0a81  PUSH DS
  00e4:0a82  MOV DS,word ptr CS:[0x0]
  00e4:0a87  PUSH BP
  00e4:0a88  MOV BP,SP
  00e4:0a8a  MOV AX,word ptr [BP + 0x14]
  00e4:0a8d  OR AX,word ptr [BP + 0x12]
  00e4:0a90  JNZ 0x00e4:0a97
  00e4:0a92  MOV AX,0x105
  00e4:0a95  JMP 0x00e4:0aea
  00e4:0a97  LES BX,[BP + 0x12]
  00e4:0a9a  CMP word ptr ES:[BX + 0x4],0x0
  00e4:0a9f  JNZ 0x00e4:0aa6
  00e4:0aa1  MOV AX,0x10a
  00e4:0aa4  JMP 0x00e4:0a95
  00e4:0aa6  TEST byte ptr [BP + 0x10],0x4
  00e4:0aaa  JZ 0x00e4:0ab1
  00e4:0aac  MOV AX,0xfdd4
  00e4:0aaf  JMP 0x00e4:0a95
  00e4:0ab1  CMP byte ptr [BP + 0xc],0x0
  00e4:0ab5  JZ 0x00e4:0ac4
  00e4:0ab7  MOV AX,word ptr [BP + 0xa]
  00e4:0aba  OR AX,word ptr [BP + 0x8]
  00e4:0abd  JNZ 0x00e4:0ac4
  00e4:0abf  MOV AX,0xfdce
  00e4:0ac2  JMP 0x00e4:0a95
  00e4:0ac4  MOV AL,byte ptr [BP + 0xc]
  00e4:0ac7  OR AL,AL
  00e4:0ac9  JZ 0x00e4:0b0e
  00e4:0acb  MOV CX,0xa4
  00e4:0ace  PUSH DS
  00e4:0acf  PUSH CX
  00e4:0ad0  INC AL
  00e4:0ad2  MOV AH,0x0
  00e4:0ad4  MOV DX,0x0
  00e4:0ad7  PUSH DX
  00e4:0ad8  PUSH AX
  00e4:0ad9  MOV AX,0x0
  00e4:0adc  PUSH AX
  00e4:0add  CALLF 0x01fa:0087
  00e4:0ae2  CMP AX,-0x1
  00e4:0ae5  JG 0x00e4:0aec
  00e4:0ae7  MOV AX,0xfdd6
  00e4:0aea  JMP 0x00e4:0b67
  00e4:0aec  MOV AL,byte ptr [BP + 0xc]
  00e4:0aef  LES BX,[0xa4]
  00e4:0af3  MOV byte ptr ES:[BX],AL
  00e4:0af6  LEA DI,[BX + 0x1]
  00e4:0af9  MOV AH,0x0
  00e4:0afb  MOV CX,AX
  00e4:0afd  PUSH ES
  00e4:0afe  LES SI,[BP + 0x8]
  00e4:0b01  PUSH DS
  00e4:0b02  PUSH ES
  00e4:0b03  MOV ES,word ptr [BP + -0x2]
  00e4:0b06  POP DS
  00e4:0b07  CLD
  00e4:0b08  MOVSB.REP ES:DI,SI
  00e4:0b0a  POP DS
  00e4:0b0b  POP CX
  00e4:0b0c  JMP 0x00e4:0b1a
  00e4:0b0e  MOV AX,0x0
  00e4:0b11  MOV DX,AX
  00e4:0b13  MOV [0xa4],AX
  00e4:0b16  MOV word ptr [0xa6],DX
  00e4:0b1a  LES BX,[BP + 0x12]
  00e4:0b1d  LES BX,ES:[BX + 0x24]
  00e4:0b21  PUSH ES
  00e4:0b22  PUSH BX
  00e4:0b23  PUSH word ptr [BP + 0xe]
  00e4:0b26  LES BX,[0xa4]
  00e4:0b2a  PUSH ES
  00e4:0b2b  PUSH BX
  00e4:0b2c  MOV AL,byte ptr [BP + 0x10]
  00e4:0b2f  OR AL,0x2
  00e4:0b31  PUSH AX
  00e4:0b32  MOV AX,0xaa
  00e4:0b35  PUSH DS
  00e4:0b36  PUSH AX
  00e4:0b37  CALLF 0x00e0:00a1
  00e4:0b3c  MOV [0xae],AX
  00e4:0b3f  CMP AX,-0x1
  00e4:0b42  JLE 0x00e4:0b67
  00e4:0b44  TEST byte ptr [BP + 0x10],0x2
  00e4:0b48  JZ 0x00e4:0b64
  00e4:0b4a  LES AX,[BP + 0x8]
  00e4:0b4d  MOV DI,ES
  00e4:0b4f  OR DI,AX
  00e4:0b51  JZ 0x00e4:0b64
  00e4:0b53  PUSH ES
  00e4:0b54  PUSH AX
  00e4:0b55  CALLF 0x01fa:0090
  00e4:0b5a  CMP AX,-0x1
  00e4:0b5d  JG 0x00e4:0b64
  00e4:0b5f  MOV AX,0xfdd3
  00e4:0b62  JMP 0x00e4:0b67
  00e4:0b64  MOV AX,0x2
  00e4:0b67  POP BP
  00e4:0b68  POP DS
  00e4:0b69  RETF 0xe

FUN_00e4_0b6c:
  00e4:0b6c  PUSH BP
  00e4:0b6d  MOV BP,SP
  00e4:0b6f  LES BX,[BP + 0xe]
  00e4:0b72  LES AX,ES:[BX + 0x2c]
  00e4:0b76  MOV [0xb4],AX
  00e4:0b79  MOV word ptr [0xb6],ES
  00e4:0b7d  LES BX,[BP + 0xe]
  00e4:0b80  LES AX,ES:[BX + 0x28]
  00e4:0b84  MOV [0xb0],AX
  00e4:0b87  MOV word ptr [0xb2],ES
  00e4:0b8b  MOV AX,word ptr [BP + 0xc]
  00e4:0b8e  OR AX,word ptr [BP + 0xa]
  00e4:0b91  JZ 0x00e4:0ba1
  00e4:0b93  CMP byte ptr [BP + 0x8],0x0
  00e4:0b97  JZ 0x00e4:0ba1
  00e4:0b99  MOV AX,word ptr [BP + 0x6]
  00e4:0b9c  OR AX,word ptr [BP + 0x4]
  00e4:0b9f  JNZ 0x00e4:0bab
  00e4:0ba1  LES BX,[0xb4]
  00e4:0ba5  CMP byte ptr ES:[BX],0x0
  00e4:0ba9  JZ 0x00e4:0c26
  00e4:0bab  LES BX,[BP + 0xe]
  00e4:0bae  PUSH ES
  00e4:0baf  PUSH BX
  00e4:0bb0  LES BX,[0xb0]
  00e4:0bb4  PUSH word ptr ES:[BX]
  00e4:0bb7  PUSH word ptr ES:[BX + 0x2]
  00e4:0bbb  MOV AX,0xb8
  00e4:0bbe  PUSH DS
  00e4:0bbf  PUSH AX
  00e4:0bc0  MOV AX,0x15d
  00e4:0bc3  PUSH DS
  00e4:0bc4  PUSH AX
  00e4:0bc5  MOV AX,0xbc
  00e4:0bc8  PUSH DS
  00e4:0bc9  PUSH AX
  00e4:0bca  CALLF 0x00de:011b
  00e4:0bcf  MOV [0xc0],AX
  00e4:0bd2  CMP AX,-0x1
  00e4:0bd5  JLE 0x00e4:0c29
  00e4:0bd7  LES BX,[BP + 0xe]
  00e4:0bda  PUSH ES
  00e4:0bdb  PUSH BX
  00e4:0bdc  LES BX,[0xb0]
  00e4:0be0  PUSH word ptr ES:[BX + 0x4]
  00e4:0be4  PUSH word ptr ES:[BX + 0x6]
  00e4:0be8  LES BX,[BP + 0xa]
  00e4:0beb  PUSH ES
  00e4:0bec  PUSH BX
  00e4:0bed  PUSH word ptr [BP + 0x8]
  00e4:0bf0  LES BX,[BP + 0x4]
  00e4:0bf3  PUSH ES
  00e4:0bf4  PUSH BX
  00e4:0bf5  CALLF 0x00e2:07fb
  00e4:0bfa  MOV [0xc0],AX
  00e4:0bfd  CMP AX,-0x1
  00e4:0c00  JLE 0x00e4:0bd5
  00e4:0c02  MOV AL,0x0
  00e4:0c04  LES BX,[0xb0]
  00e4:0c08  MOV byte ptr ES:[BX + 0xf],AL
  00e4:0c0c  MOV byte ptr ES:[BX + 0x8],AL
  00e4:0c10  MOV AX,word ptr ES:[BX + 0x4]
  00e4:0c14  MOV word ptr ES:[BX],AX
  00e4:0c17  MOV AX,word ptr ES:[BX + 0x6]
  00e4:0c1b  MOV word ptr ES:[BX + 0x2],AX
  00e4:0c1f  CMP byte ptr ES:[BX + 0x9],0x0
  00e4:0c24  JNZ 0x00e4:0c2b
  00e4:0c26  MOV AX,0x2
  00e4:0c29  JMP 0x00e4:0c85
  00e4:0c2b  MOV AL,byte ptr [BP + 0x8]
  00e4:0c2e  MOV [0x15c],AL
  00e4:0c31  LES BX,[BP + 0xa]
  00e4:0c34  PUSH ES
  00e4:0c35  PUSH BX
  00e4:0c36  LES BX,[0xb0]
  00e4:0c3a  PUSH word ptr ES:[BX + 0x9]
  00e4:0c3e  PUSH AX
  00e4:0c3f  LEA AX,[BP + 0x8]
  00e4:0c42  PUSH SS
  00e4:0c43  PUSH AX
  00e4:0c44  LEA AX,[BP + 0x4]
  00e4:0c47  PUSH SS
  00e4:0c48  PUSH AX
  00e4:0c49  CALLF 0x00de:0808
  00e4:0c4e  MOV [0xc0],AX
  00e4:0c51  CMP AX,-0x1
  00e4:0c54  JLE 0x00e4:0c85
  00e4:0c56  LES BX,[BP + 0xe]
  00e4:0c59  PUSH ES
  00e4:0c5a  PUSH BX
  00e4:0c5b  LES BX,[BP + 0xa]
  00e4:0c5e  PUSH ES
  00e4:0c5f  PUSH BX
  00e4:0c60  PUSH word ptr [0x15c]
  00e4:0c64  PUSH word ptr [BP + 0x8]
  00e4:0c67  LES BX,[BP + 0x4]
  00e4:0c6a  PUSH ES
  00e4:0c6b  PUSH BX
  00e4:0c6c  LES BX,[0xb0]
  00e4:0c70  PUSH word ptr ES:[BX + 0x9]
  00e4:0c74  MOV AL,0x0
  00e4:0c76  PUSH AX
  00e4:0c77  CALL 0x00e4:058d
  00e4:0c7a  MOV [0xc0],AX
  00e4:0c7d  CMP AX,-0x1
  00e4:0c80  JLE 0x00e4:0c85
  00e4:0c82  MOV AX,[0xc0]
  00e4:0c85  POP BP
  00e4:0c86  RET 0xe

FUN_00e4_0c89:
  00e4:0c89  PUSH BP
  00e4:0c8a  MOV BP,SP
  00e4:0c8c  LES BX,[BP + 0xc]
  00e4:0c8f  LES BX,ES:[BX + 0x20]
  00e4:0c93  MOV word ptr [0xc6],BX
  00e4:0c97  MOV word ptr [0xc8],ES
  00e4:0c9b  LES AX,ES:[BX]
  00e4:0c9e  MOV [0xc2],AX
  00e4:0ca1  MOV word ptr [0xc4],ES
  00e4:0ca5  MOV word ptr [0xca],0x0
  00e4:0cab  LES BX,[0xc6]
  00e4:0caf  MOV AX,word ptr ES:[BX + 0xc]
  00e4:0cb3  CMP AX,word ptr [0xca]
  00e4:0cb7  JBE 0x00e4:0d13
  00e4:0cb9  LES BX,[0xc2]
  00e4:0cbd  PUSH ES
  00e4:0cbe  PUSH BX
  00e4:0cbf  LES BX,[0xc6]
  00e4:0cc3  PUSH word ptr ES:[BX + 0xe]
  00e4:0cc7  CALLF 0x01e2:0002
  00e4:0ccc  MOV word ptr [0xc2],BX
  00e4:0cd0  MOV word ptr [0xc4],ES
  00e4:0cd4  CMP byte ptr ES:[BX + 0x2],0xff
  00e4:0cd9  JNZ 0x00e4:0d0d
  00e4:0cdb  LES BX,[BP + 0xc]
  00e4:0cde  PUSH ES
  00e4:0cdf  PUSH BX
  00e4:0ce0  LES BX,[0xc2]
  00e4:0ce4  PUSH word ptr ES:[BX]
  00e4:0ce7  PUSH word ptr ES:[BX + 0x1]
  00e4:0ceb  LES BX,[BP + 0x6]
  00e4:0cee  PUSH ES
  00e4:0cef  PUSH BX
  00e4:0cf0  PUSH word ptr [BP + 0xa]
  00e4:0cf3  LES BX,[0xc2]
  00e4:0cf7  LES BX,ES:[BX + 0x3]
  00e4:0cfb  PUSH ES
  00e4:0cfc  PUSH BX
  00e4:0cfd  PUSH word ptr [BP + 0x4]
  00e4:0d00  CALLF 0x00e2:097f
  00e4:0d05  MOV [0xcc],AX
  00e4:0d08  CMP AX,-0x1
  00e4:0d0b  JLE 0x00e4:0d16
  00e4:0d0d  INC word ptr [0xca]
  00e4:0d11  JMP 0x00e4:0cab
  00e4:0d13  MOV AX,0x2
  00e4:0d16  POP BP
  00e4:0d17  RET 0xc

FUN_00e4_0d1a:
  00e4:0d1a  PUSH BP
  00e4:0d1b  MOV BP,SP
  00e4:0d1d  LES BX,[BP + 0x4]
  00e4:0d20  LES AX,ES:[BX + 0x18]
  00e4:0d24  MOV [0xce],AX
  00e4:0d27  MOV word ptr [0xd0],ES
  00e4:0d2b  LES BX,[BP + 0x4]
  00e4:0d2e  LES AX,ES:[BX + 0x28]
  00e4:0d32  MOV [0xe2],AX
  00e4:0d35  MOV word ptr [0xe4],ES
  00e4:0d39  LES BX,[BP + 0x4]
  00e4:0d3c  LES AX,ES:[BX + 0x2c]
  00e4:0d40  MOV [0xd2],AX
  00e4:0d43  MOV word ptr [0xd4],ES
  00e4:0d47  LES BX,[BP + 0x4]
  00e4:0d4a  CMP word ptr ES:[BX + 0x4],0x0
  00e4:0d4f  JNZ 0x00e4:0d54
  00e4:0d51  JMP 0x00e4:0ef5
  00e4:0d54  LES SI,[0xd2]
  00e4:0d58  CMP byte ptr ES:[SI + 0x3],0xff
  00e4:0d5d  JZ 0x00e4:0d62
  00e4:0d5f  JMP 0x00e4:0ef5
  00e4:0d62  LES BX,[BP + 0x4]
  00e4:0d65  PUSH ES
  00e4:0d66  PUSH BX
  00e4:0d67  LES BX,[0xe2]
  00e4:0d6b  PUSH word ptr ES:[BX + 0x4]
  00e4:0d6f  PUSH word ptr ES:[BX + 0x6]
  00e4:0d73  MOV AX,0xda
  00e4:0d76  PUSH DS
  00e4:0d77  PUSH AX
  00e4:0d78  MOV AX,0x160
  00e4:0d7b  PUSH DS
  00e4:0d7c  PUSH AX
  00e4:0d7d  MOV AX,0xde
  00e4:0d80  PUSH DS
  00e4:0d81  PUSH AX
  00e4:0d82  CALLF 0x00de:011b
  00e4:0d87  MOV [0xe6],AX
  00e4:0d8a  CMP AX,-0x1
  00e4:0d8d  JLE 0x00e4:0ded
  00e4:0d8f  LES BX,[0xe2]
  00e4:0d93  MOV AX,word ptr ES:[BX + 0x4]
  00e4:0d97  CMP AX,word ptr ES:[BX]
  00e4:0d9a  JNZ 0x00e4:0da6
  00e4:0d9c  MOV AX,word ptr ES:[BX + 0x6]
  00e4:0da0  CMP AX,word ptr ES:[BX + 0x2]
  00e4:0da4  JZ 0x00e4:0dc4
  00e4:0da6  LES BX,[BP + 0x4]
  00e4:0da9  PUSH ES
  00e4:0daa  PUSH BX
  00e4:0dab  LES BX,[0xda]
  00e4:0daf  PUSH ES
  00e4:0db0  PUSH BX
  00e4:0db1  PUSH word ptr [0x160]
  00e4:0db5  LES BX,[0xde]
  00e4:0db9  PUSH ES
  00e4:0dba  PUSH BX
  00e4:0dbb  CALL 0x00e4:0b6c
  00e4:0dbe  MOV [0xe6],AX
  00e4:0dc1  JMP 0x00e4:0ede
  00e4:0dc4  LES BX,[0xe2]
  00e4:0dc8  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:0dcc  CMP AL,byte ptr ES:[BX + 0x8]
  00e4:0dd0  JNZ 0x00e4:0e36
  00e4:0dd2  LES BX,[BP + 0x4]
  00e4:0dd5  PUSH ES
  00e4:0dd6  PUSH BX
  00e4:0dd7  PUSH word ptr [0x160]
  00e4:0ddb  LES BX,[0xde]
  00e4:0ddf  PUSH ES
  00e4:0de0  PUSH BX
  00e4:0de1  MOV AL,0x0
  00e4:0de3  PUSH AX
  00e4:0de4  CALL 0x00e4:0c89
  00e4:0de7  MOV [0xe6],AX
  00e4:0dea  CMP AX,-0x1
  00e4:0ded  JLE 0x00e4:0e1b
  00e4:0def  LES BX,[0xe2]
  00e4:0df3  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:0df7  OR AL,AL
  00e4:0df9  JZ 0x00e4:0e64
  00e4:0dfb  LES BX,[0xda]
  00e4:0dff  PUSH ES
  00e4:0e00  PUSH BX
  00e4:0e01  PUSH AX
  00e4:0e02  PUSH word ptr [0x160]
  00e4:0e06  MOV AX,0x15f
  00e4:0e09  PUSH DS
  00e4:0e0a  PUSH AX
  00e4:0e0b  MOV AX,0xde
  00e4:0e0e  PUSH DS
  00e4:0e0f  PUSH AX
  00e4:0e10  CALLF 0x00de:0808
  00e4:0e15  MOV [0xe6],AX
  00e4:0e18  CMP AX,-0x1
  00e4:0e1b  JLE 0x00e4:0e81
  00e4:0e1d  LES BX,[BP + 0x4]
  00e4:0e20  PUSH ES
  00e4:0e21  PUSH BX
  00e4:0e22  PUSH word ptr [0x15f]
  00e4:0e26  LES BX,[0xde]
  00e4:0e2a  PUSH ES
  00e4:0e2b  PUSH BX
  00e4:0e2c  PUSH word ptr [0x160]
  00e4:0e30  CALL 0x00e4:0c89
  00e4:0e33  JMP 0x00e4:0ed3
  00e4:0e36  LES BX,[0xe2]
  00e4:0e3a  CMP byte ptr ES:[BX + 0x9],0x0
  00e4:0e3f  JNZ 0x00e4:0e66
  00e4:0e41  LES BX,[BP + 0x4]
  00e4:0e44  PUSH ES
  00e4:0e45  PUSH BX
  00e4:0e46  LES BX,[0xda]
  00e4:0e4a  PUSH ES
  00e4:0e4b  PUSH BX
  00e4:0e4c  PUSH word ptr [0x160]
  00e4:0e50  PUSH word ptr [0x15f]
  00e4:0e54  LES BX,[0xde]
  00e4:0e58  PUSH ES
  00e4:0e59  PUSH BX
  00e4:0e5a  MOV AL,0x0
  00e4:0e5c  PUSH AX
  00e4:0e5d  PUSH AX
  00e4:0e5e  CALL 0x00e4:058d
  00e4:0e61  MOV [0xe6],AX
  00e4:0e64  JMP 0x00e4:0edb
  00e4:0e66  LES BX,[BP + 0x4]
  00e4:0e69  PUSH ES
  00e4:0e6a  PUSH BX
  00e4:0e6b  PUSH word ptr [0x160]
  00e4:0e6f  LES BX,[0xde]
  00e4:0e73  PUSH ES
  00e4:0e74  PUSH BX
  00e4:0e75  MOV AL,0x0
  00e4:0e77  PUSH AX
  00e4:0e78  CALL 0x00e4:0c89
  00e4:0e7b  MOV [0xe6],AX
  00e4:0e7e  CMP AX,-0x1
  00e4:0e81  JLE 0x00e4:0eaa
  00e4:0e83  LES BX,[0xda]
  00e4:0e87  PUSH ES
  00e4:0e88  PUSH BX
  00e4:0e89  LES BX,[0xe2]
  00e4:0e8d  PUSH word ptr ES:[BX + 0x9]
  00e4:0e91  PUSH word ptr [0x160]
  00e4:0e95  MOV AX,0x15f
  00e4:0e98  PUSH DS
  00e4:0e99  PUSH AX
  00e4:0e9a  MOV AX,0xde
  00e4:0e9d  PUSH DS
  00e4:0e9e  PUSH AX
  00e4:0e9f  CALLF 0x00de:0808
  00e4:0ea4  MOV [0xe6],AX
  00e4:0ea7  CMP AX,-0x1
  00e4:0eaa  JLE 0x00e4:0f1c
  00e4:0eac  LES BX,[BP + 0x4]
  00e4:0eaf  PUSH ES
  00e4:0eb0  PUSH BX
  00e4:0eb1  LES BX,[0xda]
  00e4:0eb5  PUSH ES
  00e4:0eb6  PUSH BX
  00e4:0eb7  PUSH word ptr [0x160]
  00e4:0ebb  PUSH word ptr [0x15f]
  00e4:0ebf  LES BX,[0xde]
  00e4:0ec3  PUSH ES
  00e4:0ec4  PUSH BX
  00e4:0ec5  LES BX,[0xe2]
  00e4:0ec9  PUSH word ptr ES:[BX + 0x9]
  00e4:0ecd  MOV AL,0x0
  00e4:0ecf  PUSH AX
  00e4:0ed0  CALL 0x00e4:058d
  00e4:0ed3  MOV [0xe6],AX
  00e4:0ed6  CMP AX,-0x1
  00e4:0ed9  JLE 0x00e4:0f1c
  00e4:0edb  MOV AX,[0xe6]
  00e4:0ede  CMP AX,-0x1
  00e4:0ee1  JLE 0x00e4:0f1c
  00e4:0ee3  LES BX,[BP + 0x4]
  00e4:0ee6  PUSH ES
  00e4:0ee7  PUSH BX
  00e4:0ee8  CALLF 0x00e0:0413
  00e4:0eed  MOV [0xe6],AX
  00e4:0ef0  CMP AX,-0x1
  00e4:0ef3  JLE 0x00e4:0f1c
  00e4:0ef5  LES BX,[0xce]
  00e4:0ef9  LES BX,ES:[BX]
  00e4:0efc  PUSH ES
  00e4:0efd  PUSH BX
  00e4:0efe  MOV AL,0xff
  00e4:0f00  PUSH AX
  00e4:0f01  CALLF 0x01f5:003f
  00e4:0f06  CMP AX,-0x1
  00e4:0f09  JG 0x00e4:0f10
  00e4:0f0b  MOV AX,0xfddb
  00e4:0f0e  JMP 0x00e4:0f1c
  00e4:0f10  LES BX,[0xe2]
  00e4:0f14  MOV byte ptr ES:[BX + 0xe],0xff
  00e4:0f19  MOV AX,0x2
  00e4:0f1c  POP BP
  00e4:0f1d  RET 0x4

FUN_00e4_0f20:
  00e4:0f20  PUSH BP
  00e4:0f21  MOV BP,SP
  00e4:0f23  LES BX,[BP + 0x4]
  00e4:0f26  LES AX,ES:[BX + 0x18]
  00e4:0f2a  MOV [0xe8],AX
  00e4:0f2d  MOV word ptr [0xea],ES
  00e4:0f31  LES BX,[BP + 0x4]
  00e4:0f34  LES AX,ES:[BX + 0x28]
  00e4:0f38  MOV [0xec],AX
  00e4:0f3b  MOV word ptr [0xee],ES
  00e4:0f3f  LES BX,[0xe8]
  00e4:0f43  LES BX,ES:[BX]
  00e4:0f46  PUSH ES
  00e4:0f47  PUSH BX
  00e4:0f48  MOV AL,0x0
  00e4:0f4a  PUSH AX
  00e4:0f4b  CALLF 0x01f5:003f
  00e4:0f50  CMP AX,-0x1
  00e4:0f53  JG 0x00e4:0f5a
  00e4:0f55  MOV AX,0xfdda
  00e4:0f58  JMP 0x00e4:0f66
  00e4:0f5a  LES BX,[0xec]
  00e4:0f5e  MOV byte ptr ES:[BX + 0xe],0x0
  00e4:0f63  MOV AX,0x2
  00e4:0f66  POP BP
  00e4:0f67  RET 0x4

MBASRV_17_APR_84_0f6a:
  00e4:0f6a  PUSH DS
  00e4:0f6b  MOV DS,word ptr CS:[0x0]
  00e4:0f70  PUSH BP
  00e4:0f71  MOV BP,SP
  00e4:0f73  MOV AX,word ptr [BP + 0xc]
  00e4:0f76  OR AX,word ptr [BP + 0xa]
  00e4:0f79  JNZ 0x00e4:0f80
  00e4:0f7b  MOV AX,0x105
  00e4:0f7e  JMP 0x00e4:0fe7
  00e4:0f80  LES BX,[BP + 0xa]
  00e4:0f83  LES AX,ES:[BX + 0x28]
  00e4:0f87  MOV [0xf2],AX
  00e4:0f8a  MOV word ptr [0xf4],ES
  00e4:0f8e  LES BX,[BP + 0xa]
  00e4:0f91  LES AX,ES:[BX + 0x2c]
  00e4:0f95  MOV [0xf6],AX
  00e4:0f98  MOV word ptr [0xf8],ES
  00e4:0f9c  MOV BX,AX
  00e4:0f9e  CMP byte ptr ES:[BX + 0x3],0x0
  00e4:0fa3  JNZ 0x00e4:0fc0
  00e4:0fa5  LES BX,[BP + 0xa]
  00e4:0fa8  PUSH ES
  00e4:0fa9  PUSH BX
  00e4:0faa  LES BX,[0xf2]
  00e4:0fae  LEA AX,[BX + 0xe]
  00e4:0fb1  PUSH ES
  00e4:0fb2  PUSH AX
  00e4:0fb3  CALLF 0x00e4:1016
  00e4:0fb8  MOV [0xfa],AX
  00e4:0fbb  CMP AX,-0x1
  00e4:0fbe  JLE 0x00e4:1011
  00e4:0fc0  CMP byte ptr [BP + 0x8],0x0
  00e4:0fc4  JNZ 0x00e4:0fd3
  00e4:0fc6  LES BX,[0xf2]
  00e4:0fca  CMP byte ptr ES:[BX + 0xe],0xff
  00e4:0fcf  JNZ 0x00e4:0fe9
  00e4:0fd1  JMP 0x00e4:1004
  00e4:0fd3  MOV AL,0x2
  00e4:0fd5  CMP byte ptr [BP + 0x8],AL
  00e4:0fd8  JNZ 0x00e4:0ff3
  00e4:0fda  LES BX,[0xf2]
  00e4:0fde  CMP byte ptr ES:[BX + 0xe],0xff
  00e4:0fe3  JNZ 0x00e4:0fe9
  00e4:0fe5  MOV AH,0x0
  00e4:0fe7  JMP 0x00e4:1011
  00e4:0fe9  LES BX,[BP + 0xa]
  00e4:0fec  PUSH ES
  00e4:0fed  PUSH BX
  00e4:0fee  CALL 0x00e4:0d1a
  00e4:0ff1  JMP 0x00e4:1011
  00e4:0ff3  CMP byte ptr [BP + 0x8],0x1
  00e4:0ff7  JNZ 0x00e4:100e
  00e4:0ff9  LES BX,[0xf2]
  00e4:0ffd  CMP byte ptr ES:[BX + 0xe],0x0
  00e4:1002  JZ 0x00e4:100e
  00e4:1004  LES BX,[BP + 0xa]
  00e4:1007  PUSH ES
  00e4:1008  PUSH BX
  00e4:1009  CALL 0x00e4:0f20
  00e4:100c  JMP 0x00e4:1011
  00e4:100e  MOV AX,0x2
  00e4:1011  POP BP
  00e4:1012  POP DS
  00e4:1013  RETF 0x6

MBASRV_17_APR_84_1016:
  00e4:1016  PUSH DS
  00e4:1017  MOV DS,word ptr CS:[0x0]
  00e4:101c  PUSH BP
  00e4:101d  MOV BP,SP
  00e4:101f  LES BX,[BP + 0x8]
  00e4:1022  MOV byte ptr ES:[BX],0x0
  00e4:1026  MOV AX,word ptr [BP + 0xe]
  00e4:1029  OR AX,word ptr [BP + 0xc]
  00e4:102c  JNZ 0x00e4:1033
  00e4:102e  MOV AX,0x105
  00e4:1031  JMP 0x00e4:1095
  00e4:1033  MOV AX,word ptr [BP + 0xa]
  00e4:1036  OR AX,word ptr [BP + 0x8]
  00e4:1039  JNZ 0x00e4:1040
  00e4:103b  MOV AX,0xfddc
  00e4:103e  JMP 0x00e4:1095
  00e4:1040  LES BX,[BP + 0xc]
  00e4:1043  LES BX,ES:[BX + 0x18]
  00e4:1047  MOV word ptr [0xfc],BX
  00e4:104b  MOV word ptr [0xfe],ES
  00e4:104f  LES BX,ES:[BX + 0x4]
  00e4:1053  MOV word ptr [0x100],BX
  00e4:1057  MOV word ptr [0x102],ES
  00e4:105b  CMP byte ptr ES:[BX + 0x8],0x0
  00e4:1060  JZ 0x00e4:1092
  00e4:1062  LES BX,[0xfc]
  00e4:1066  LES BX,ES:[BX]
  00e4:1069  PUSH ES
  00e4:106a  PUSH BX
  00e4:106b  MOV AX,0x161
  00e4:106e  PUSH DS
  00e4:106f  PUSH AX
  00e4:1070  CALLF 0x01f5:0036
  00e4:1075  MOV [0x104],AX
  00e4:1078  CMP AX,-0x1
  00e4:107b  JG 0x00e4:1082
  00e4:107d  MOV AX,0xfddd
  00e4:1080  JMP 0x00e4:1095
  00e4:1082  CMP byte ptr [0x161],0xff
  00e4:1087  JNZ 0x00e4:1092
  00e4:1089  MOV AL,[0x162]
  00e4:108c  LES BX,[BP + 0x8]
  00e4:108f  MOV byte ptr ES:[BX],AL
  00e4:1092  MOV AX,0x2
  00e4:1095  POP BP
  00e4:1096  POP DS
  00e4:1097  RETF 0x8

MBASRV_17_APR_84_109a:
  00e4:109a  PUSH DS
  00e4:109b  MOV DS,word ptr CS:[0x0]
  00e4:10a0  PUSH BP
  00e4:10a1  MOV BP,SP
  00e4:10a3  MOV AX,word ptr [BP + 0x16]
  00e4:10a6  OR AX,word ptr [BP + 0x14]
  00e4:10a9  JNZ 0x00e4:10b0
  00e4:10ab  MOV AX,0x105
  00e4:10ae  JMP 0x00e4:111d
  00e4:10b0  LES BX,[BP + 0x14]
  00e4:10b3  CMP word ptr ES:[BX + 0x4],0x0
  00e4:10b8  JNZ 0x00e4:10bf
  00e4:10ba  MOV AX,0x10a
  00e4:10bd  JMP 0x00e4:111d
  00e4:10bf  LES BX,[BP + 0x14]
  00e4:10c2  LES AX,ES:[BX + 0x28]
  00e4:10c6  MOV [0x112],AX
  00e4:10c9  MOV word ptr [0x114],ES
  00e4:10cd  LES BX,[BP + 0x14]
  00e4:10d0  LES AX,ES:[BX + 0x2c]
  00e4:10d4  MOV [0x116],AX
  00e4:10d7  MOV word ptr [0x118],ES
  00e4:10db  MOV AL,0x2
  00e4:10dd  CMP byte ptr [BP + 0x12],AL
  00e4:10e0  JZ 0x00e4:10f0
  00e4:10e2  MOV AL,0x1
  00e4:10e4  CMP byte ptr [BP + 0x12],AL
  00e4:10e7  JZ 0x00e4:10f0
  00e4:10e9  MOV AL,0x3
  00e4:10eb  CMP byte ptr [BP + 0x12],AL
  00e4:10ee  JNZ 0x00e4:10f5
  00e4:10f0  MOV [0x16f],AL
  00e4:10f3  JMP 0x00e4:1100
  00e4:10f5  CMP byte ptr [BP + 0x12],0x0
  00e4:10f9  JNZ 0x00e4:111a
  00e4:10fb  MOV byte ptr [0x16f],0x0
  00e4:1100  LES BX,[0x112]
  00e4:1104  MOV AX,word ptr ES:[BX]
  00e4:1107  CMP AX,word ptr ES:[BX + 0x4]
  00e4:110b  JNZ 0x00e4:1117
  00e4:110d  MOV AX,word ptr ES:[BX + 0x2]
  00e4:1111  CMP AX,word ptr ES:[BX + 0x6]
  00e4:1115  JZ 0x00e4:1120
  00e4:1117  JMP 0x00e4:1359
  00e4:111a  MOV AX,0x104
  00e4:111d  JMP 0x00e4:135c
  00e4:1120  LES BX,[0x116]
  00e4:1124  CMP byte ptr ES:[BX + 0x3],0xff
  00e4:1129  JNZ 0x00e4:1136
  00e4:112b  LES BX,[0x112]
  00e4:112f  CMP byte ptr ES:[BX + 0xe],0x0
  00e4:1134  JZ 0x00e4:1117
  00e4:1136  LES BX,[BP + 0x14]
  00e4:1139  PUSH ES
  00e4:113a  PUSH BX
  00e4:113b  LES BX,[0x112]
  00e4:113f  PUSH word ptr ES:[BX]
  00e4:1142  PUSH word ptr ES:[BX + 0x2]
  00e4:1146  MOV AX,0x106
  00e4:1149  PUSH DS
  00e4:114a  PUSH AX
  00e4:114b  MOV AX,0x16d
  00e4:114e  PUSH DS
  00e4:114f  PUSH AX
  00e4:1150  MOV AX,0x10a
  00e4:1153  PUSH DS
  00e4:1154  PUSH AX
  00e4:1155  CALLF 0x00de:011b
  00e4:115a  MOV [0x11a],AX
  00e4:115d  CMP AX,-0x1
  00e4:1160  JLE 0x00e4:111d
  00e4:1162  MOV AL,[0x16d]
  00e4:1165  MOV [0x16c],AL
  00e4:1168  MOV DI,word ptr [0x108]
  00e4:116c  OR DI,word ptr [0x106]
  00e4:1170  JZ 0x00e4:1117
  00e4:1172  OR AL,AL
  00e4:1174  JZ 0x00e4:1117
  00e4:1176  MOV AX,[0x10c]
  00e4:1179  OR AX,word ptr [0x10a]
  00e4:117d  JZ 0x00e4:1117
  00e4:117f  CMP byte ptr [BP + 0x10],0xff
  00e4:1183  JZ 0x00e4:1188
  00e4:1185  JMP 0x00e4:1289
  00e4:1188  MOV byte ptr [0x16e],0x0
  00e4:118d  MOV AL,[0x16e]
  00e4:1190  CMP byte ptr [0x16d],AL
  00e4:1194  JBE 0x00e4:11ee
  00e4:1196  LES BX,[BP + 0x14]
  00e4:1199  PUSH ES
  00e4:119a  PUSH BX
  00e4:119b  MOV AH,0x0
  00e4:119d  SHL AX,0x1
  00e4:119f  SHL AX,0x1
  00e4:11a1  MOV SI,AX
  00e4:11a3  LES BX,[0x10a]
  00e4:11a7  LEA AX,[BX + SI]
  00e4:11a9  PUSH ES
  00e4:11aa  PUSH AX
  00e4:11ab  MOV AX,0x10e
  00e4:11ae  PUSH DS
  00e4:11af  PUSH AX
  00e4:11b0  CALLF 0x00e2:01b5
  00e4:11b5  MOV [0x11a],AX
  00e4:11b8  CMP AX,-0x1
  00e4:11bb  JLE 0x00e4:1160
  00e4:11bd  LES BX,[BP + 0x14]
  00e4:11c0  PUSH ES
  00e4:11c1  PUSH BX
  00e4:11c2  LES BX,[0x10e]
  00e4:11c6  PUSH ES
  00e4:11c7  PUSH BX
  00e4:11c8  PUSH word ptr [0x16e]
  00e4:11cc  PUSH word ptr [0x16f]
  00e4:11d0  LES BX,[BP + 0xc]
  00e4:11d3  PUSH ES
  00e4:11d4  PUSH BX
  00e4:11d5  PUSH word ptr [BP + 0xa]
  00e4:11d8  PUSH word ptr [BP + 0x8]
  00e4:11db  CALLF 0x00e2:0c95
  00e4:11e0  MOV [0x11a],AX
  00e4:11e3  CMP AX,-0x1
  00e4:11e6  JLE 0x00e4:11bb
  00e4:11e8  INC byte ptr [0x16e]
  00e4:11ec  JMP 0x00e4:118d
  00e4:11ee  LES BX,[0x112]
  00e4:11f2  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:11f6  OR AL,AL
  00e4:11f8  JZ 0x00e4:117d
  00e4:11fa  LES BX,[0x106]
  00e4:11fe  PUSH ES
  00e4:11ff  PUSH BX
  00e4:1200  PUSH AX
  00e4:1201  PUSH word ptr [0x16c]
  00e4:1205  MOV AX,0x16d
  00e4:1208  PUSH DS
  00e4:1209  PUSH AX
  00e4:120a  MOV AX,0x10a
  00e4:120d  PUSH DS
  00e4:120e  PUSH AX
  00e4:120f  CALLF 0x00de:0808
  00e4:1214  MOV [0x11a],AX
  00e4:1217  CMP AX,-0x1
  00e4:121a  JLE 0x00e4:11bb
  00e4:121c  MOV byte ptr [0x16e],0x0
  00e4:1221  MOV AL,[0x16e]
  00e4:1224  CMP byte ptr [0x16d],AL
  00e4:1228  JA 0x00e4:122d
  00e4:122a  JMP 0x00e4:1359
  00e4:122d  LES BX,[BP + 0x14]
  00e4:1230  PUSH ES
  00e4:1231  PUSH BX
  00e4:1232  MOV AH,0x0
  00e4:1234  SHL AX,0x1
  00e4:1236  SHL AX,0x1
  00e4:1238  MOV SI,AX
  00e4:123a  LES BX,[0x10a]
  00e4:123e  LEA AX,[BX + SI]
  00e4:1240  PUSH ES
  00e4:1241  PUSH AX
  00e4:1242  MOV AX,0x10e
  00e4:1245  PUSH DS
  00e4:1246  PUSH AX
  00e4:1247  CALLF 0x00e2:01b5
  00e4:124c  MOV [0x11a],AX
  00e4:124f  CMP AX,-0x1
  00e4:1252  JLE 0x00e4:11e6
  00e4:1254  LES BX,[BP + 0x14]
  00e4:1257  PUSH ES
  00e4:1258  PUSH BX
  00e4:1259  LES BX,[0x10e]
  00e4:125d  PUSH ES
  00e4:125e  PUSH BX
  00e4:125f  MOV AL,[0x16c]
  00e4:1262  ADD AL,byte ptr [0x16e]
  00e4:1266  PUSH AX
  00e4:1267  PUSH word ptr [0x16f]
  00e4:126b  LES BX,[BP + 0xc]
  00e4:126e  PUSH ES
  00e4:126f  PUSH BX
  00e4:1270  PUSH word ptr [BP + 0xa]
  00e4:1273  PUSH word ptr [BP + 0x8]
  00e4:1276  CALLF 0x00e2:0c95
  00e4:127b  MOV [0x11a],AX
  00e4:127e  CMP AX,-0x1
  00e4:1281  JLE 0x00e4:121a
  00e4:1283  INC byte ptr [0x16e]
  00e4:1287  JMP 0x00e4:1221
  00e4:1289  MOV AL,byte ptr [BP + 0x10]
  00e4:128c  CMP AL,byte ptr [0x16d]
  00e4:1290  JNC 0x00e4:12c9
  00e4:1292  LES BX,[BP + 0x14]
  00e4:1295  PUSH ES
  00e4:1296  PUSH BX
  00e4:1297  MOV AH,0x0
  00e4:1299  SHL AX,0x1
  00e4:129b  SHL AX,0x1
  00e4:129d  MOV SI,AX
  00e4:129f  LES BX,[0x10a]
  00e4:12a3  LEA AX,[BX + SI]
  00e4:12a5  PUSH ES
  00e4:12a6  PUSH AX
  00e4:12a7  MOV AX,0x10e
  00e4:12aa  PUSH DS
  00e4:12ab  PUSH AX
  00e4:12ac  CALLF 0x00e2:01b5
  00e4:12b1  MOV [0x11a],AX
  00e4:12b4  CMP AX,-0x1
  00e4:12b7  JLE 0x00e4:1252
  00e4:12b9  LES BX,[BP + 0x14]
  00e4:12bc  PUSH ES
  00e4:12bd  PUSH BX
  00e4:12be  LES BX,[0x10e]
  00e4:12c2  PUSH ES
  00e4:12c3  PUSH BX
  00e4:12c4  PUSH word ptr [BP + 0x10]
  00e4:12c7  JMP 0x00e4:133d
  00e4:12c9  LES BX,[0x112]
  00e4:12cd  MOV AL,byte ptr ES:[BX + 0x8]
  00e4:12d1  OR AL,AL
  00e4:12d3  JNZ 0x00e4:12d8
  00e4:12d5  JMP 0x00e4:1359
  00e4:12d8  LES BX,[0x106]
  00e4:12dc  PUSH ES
  00e4:12dd  PUSH BX
  00e4:12de  PUSH AX
  00e4:12df  PUSH word ptr [0x16c]
  00e4:12e3  MOV AX,0x16d
  00e4:12e6  PUSH DS
  00e4:12e7  PUSH AX
  00e4:12e8  MOV AX,0x10a
  00e4:12eb  PUSH DS
  00e4:12ec  PUSH AX
  00e4:12ed  CALLF 0x00de:0808
  00e4:12f2  MOV [0x11a],AX
  00e4:12f5  CMP AX,-0x1
  00e4:12f8  JLE 0x00e4:135c
  00e4:12fa  MOV AL,byte ptr [BP + 0x10]
  00e4:12fd  CMP AL,byte ptr [0x16d]
  00e4:1301  JNC 0x00e4:1359
  00e4:1303  LES BX,[BP + 0x14]
  00e4:1306  PUSH ES
  00e4:1307  PUSH BX
  00e4:1308  MOV AH,0x0
  00e4:130a  SHL AX,0x1
  00e4:130c  SHL AX,0x1
  00e4:130e  MOV SI,AX
  00e4:1310  LES BX,[0x10a]
  00e4:1314  LEA AX,[BX + SI]
  00e4:1316  PUSH ES
  00e4:1317  PUSH AX
  00e4:1318  MOV AX,0x10e
  00e4:131b  PUSH DS
  00e4:131c  PUSH AX
  00e4:131d  CALLF 0x00e2:01b5
  00e4:1322  MOV [0x11a],AX
  00e4:1325  CMP AX,-0x1
  00e4:1328  JLE 0x00e4:135c
  00e4:132a  LES BX,[BP + 0x14]
  00e4:132d  PUSH ES
  00e4:132e  PUSH BX
  00e4:132f  LES BX,[0x10e]
  00e4:1333  PUSH ES
  00e4:1334  PUSH BX
  00e4:1335  MOV AL,byte ptr [BP + 0x10]
  00e4:1338  ADD AL,byte ptr [0x16c]
  00e4:133c  PUSH AX
  00e4:133d  PUSH word ptr [0x16f]
  00e4:1341  LES BX,[BP + 0xc]
  00e4:1344  PUSH ES
  00e4:1345  PUSH BX
  00e4:1346  PUSH word ptr [BP + 0xa]
  00e4:1349  PUSH word ptr [BP + 0x8]
  00e4:134c  CALLF 0x00e2:0c95
  00e4:1351  MOV [0x11a],AX
  00e4:1354  CMP AX,-0x1
  00e4:1357  JLE 0x00e4:135c
  00e4:1359  MOV AX,0x2
  00e4:135c  POP BP
  00e4:135d  POP DS
  00e4:135e  RETF 0x10

MBASRV_17_APR_84_1361:
  00e4:1361  PUSH DS
  00e4:1362  MOV DS,word ptr CS:[0x0]
  00e4:1367  PUSH BP
  00e4:1368  MOV BP,SP
  00e4:136a  MOV AX,word ptr [BP + 0x14]
  00e4:136d  OR AX,word ptr [BP + 0x12]
  00e4:1370  JNZ 0x00e4:1377
  00e4:1372  MOV AX,0x105
  00e4:1375  JMP 0x00e4:13ba
  00e4:1377  MOV AL,byte ptr [BP + 0x10]
  00e4:137a  CMP AL,0x1
  00e4:137c  JZ 0x00e4:138f
  00e4:137e  CMP AL,0x2
  00e4:1380  JZ 0x00e4:138f
  00e4:1382  CMP AL,0x3
  00e4:1384  JZ 0x00e4:138f
  00e4:1386  OR AL,AL
  00e4:1388  JZ 0x00e4:138f
  00e4:138a  MOV AX,0x104
  00e4:138d  JMP 0x00e4:1375
  00e4:138f  LES BX,[BP + 0x12]
  00e4:1392  LES BX,ES:[BX + 0x18]
  00e4:1396  MOV word ptr [0x11c],BX
  00e4:139a  MOV word ptr [0x11e],ES
  00e4:139e  LES AX,ES:[BX + 0xa]
  00e4:13a2  MOV DI,ES
  00e4:13a4  OR DI,AX
  00e4:13a6  JZ 0x00e4:13bc
  00e4:13a8  PUSH ES
  00e4:13a9  PUSH AX
  00e4:13aa  CALLF 0x01fa:0090
  00e4:13af  MOV [0x120],AX
  00e4:13b2  CMP AX,-0x1
  00e4:13b5  JG 0x00e4:13bc
  00e4:13b7  MOV AX,0xfde3
  00e4:13ba  JMP 0x00e4:142d
  00e4:13bc  MOV AL,0x0
  00e4:13be  LES BX,[0x11c]
  00e4:13c2  MOV byte ptr ES:[BX + 0xe],AL
  00e4:13c6  MOV byte ptr ES:[BX + 0x9],AL
  00e4:13ca  MOV CX,0x0
  00e4:13cd  MOV DX,CX
  00e4:13cf  MOV word ptr ES:[BX + 0xa],CX
  00e4:13d3  MOV word ptr ES:[BX + 0xc],DX
  00e4:13d7  MOV CL,byte ptr [BP + 0x10]
  00e4:13da  OR CL,CL
  00e4:13dc  JZ 0x00e4:142a
  00e4:13de  MOV byte ptr ES:[BX + 0xe],CL
  00e4:13e2  MOV CL,byte ptr [BP + 0xe]
  00e4:13e5  MOV byte ptr ES:[BX + 0x9],CL
  00e4:13e9  OR CL,CL
  00e4:13eb  JZ 0x00e4:142a
  00e4:13ed  LEA DX,[BX + 0xa]
  00e4:13f0  PUSH ES
  00e4:13f1  PUSH DX
  00e4:13f2  MOV CH,0x0
  00e4:13f4  MOV DX,0x0
  00e4:13f7  PUSH DX
  00e4:13f8  PUSH CX
  00e4:13f9  MOV AH,0x0
  00e4:13fb  PUSH AX
  00e4:13fc  CALLF 0x01fa:0087
  00e4:1401  MOV [0x120],AX
  00e4:1404  CMP AX,-0x1
  00e4:1407  JG 0x00e4:140e
  00e4:1409  MOV AX,0xfde2
  00e4:140c  JMP 0x00e4:142d
  00e4:140e  LES BX,[0x11c]
  00e4:1412  LES DI,ES:[BX + 0xa]
  00e4:1416  PUSH ES
  00e4:1417  LES SI,[BP + 0xa]
  00e4:141a  MOV CL,byte ptr [BP + 0xe]
  00e4:141d  MOV CH,0x0
  00e4:141f  PUSH DS
  00e4:1420  PUSH ES
  00e4:1421  MOV ES,word ptr [BP + -0x2]
  00e4:1424  POP DS
  00e4:1425  CLD
  00e4:1426  MOVSB.REP ES:DI,SI
  00e4:1428  POP DS
  00e4:1429  POP CX
  00e4:142a  MOV AX,0x2
  00e4:142d  POP BP
  00e4:142e  POP DS
  00e4:142f  RETF 0xe

MBASRV_17_APR_84_1432:
  00e4:1432  PUSH DS
  00e4:1433  MOV DS,word ptr CS:[0x0]
  00e4:1438  PUSH BP
  00e4:1439  MOV BP,SP
  00e4:143b  MOV AX,word ptr [BP + 0xe]
  00e4:143e  OR AX,word ptr [BP + 0xc]
  00e4:1441  JNZ 0x00e4:1449
  00e4:1443  MOV AX,0x105
  00e4:1446  JMP 0x00e4:1587
  00e4:1449  CMP word ptr [BP + 0xa],0x8
  00e4:144d  JBE 0x00e4:1452
  00e4:144f  JMP 0x00e4:152b
  00e4:1452  LES BX,[BP + 0xc]
  00e4:1455  LES AX,ES:[BX + 0x28]
  00e4:1459  MOV [0x12a],AX
  00e4:145c  MOV word ptr [0x12c],ES
  00e4:1460  LES BX,[BP + 0xc]
  00e4:1463  LES AX,ES:[BX + 0x2c]
  00e4:1467  MOV [0x12e],AX
  00e4:146a  MOV word ptr [0x130],ES
  00e4:146e  LES BX,[BP + 0xc]
  00e4:1471  LES BX,ES:[BX + 0x18]
  00e4:1475  MOV word ptr [0x122],BX
  00e4:1479  MOV word ptr [0x124],ES
  00e4:147d  LES AX,ES:[BX + 0x4]
  00e4:1481  MOV [0x126],AX
  00e4:1484  MOV word ptr [0x128],ES
  00e4:1488  MOV word ptr [0x132],0x2
  00e4:148e  MOV BX,word ptr [BP + 0xa]
  00e4:1491  SHL BX,0x1
  00e4:1493  JMP word ptr CS:[BX + 0x1498]
  00e4:14aa  MOV AL,byte ptr [BP + 0x8]
  00e4:14ad  LES BX,[0x12e]
  00e4:14b1  MOV byte ptr ES:[BX + 0x2],AL
  00e4:14b5  JMP 0x00e4:150f
  00e4:14b7  LES BX,[0x12a]
  00e4:14bb  MOV AL,byte ptr [BP + 0x8]
  00e4:14be  CMP byte ptr ES:[BX + 0xc],AL
  00e4:14c2  JZ 0x00e4:14b5
  00e4:14c4  MOV byte ptr ES:[BX + 0xc],AL
  00e4:14c8  CMP AL,0xff
  00e4:14ca  JNZ 0x00e4:14b5
  00e4:14cc  LES SI,[BP + 0xc]
  00e4:14cf  CMP word ptr ES:[SI + 0x4],0x0
  00e4:14d4  JZ 0x00e4:14b5
  00e4:14d6  LES BX,[0x12a]
  00e4:14da  MOV AX,word ptr ES:[BX + 0x4]
  00e4:14de  CMP AX,word ptr ES:[BX]
  00e4:14e1  JNZ 0x00e4:14fb
  00e4:14e3  MOV AX,word ptr ES:[BX + 0x6]
  00e4:14e7  CMP AX,word ptr ES:[BX + 0x2]
  00e4:14eb  JNZ 0x00e4:14fb
  00e4:14ed  MOV AL,byte ptr ES:[BX + 0x9]
  00e4:14f1  CMP AL,byte ptr ES:[BX + 0x8]
  00e4:14f5  JZ 0x00e4:14b5
  00e4:14f7  OR AL,AL
  00e4:14f9  JZ 0x00e4:14b5
  00e4:14fb  LES BX,[BP + 0xc]
  00e4:14fe  PUSH ES
  00e4:14ff  PUSH BX
  00e4:1500  LES BX,[0x12a]
  00e4:1504  LEA AX,[BX + 0x4]
  00e4:1507  PUSH ES
  00e4:1508  PUSH AX
  00e4:1509  CALL 0x00e4:00b2
  00e4:150c  MOV [0x132],AX
  00e4:150f  JMP 0x00e4:1584
  00e4:1511  MOV AL,byte ptr [BP + 0x8]
  00e4:1514  LES BX,[0x12e]
  00e4:1518  MOV byte ptr ES:[BX + 0x5],AL
  00e4:151c  JMP 0x00e4:1584
  00e4:151e  MOV AL,byte ptr [BP + 0x8]
  00e4:1521  LES BX,[0x12e]
  00e4:1525  MOV byte ptr ES:[BX + 0x6],AL
  00e4:1529  JMP 0x00e4:1584
  00e4:152b  MOV AX,0xfde1
  00e4:152e  JMP 0x00e4:1587
  00e4:1530  MOV AL,byte ptr [BP + 0x8]
  00e4:1533  LES BX,[0x12e]
  00e4:1537  MOV byte ptr ES:[BX + 0x4],AL
  00e4:153b  JMP 0x00e4:1584
  00e4:153d  LES BX,[BP + 0xc]
  00e4:1540  PUSH ES
  00e4:1541  PUSH BX
  00e4:1542  MOV AX,0x170
  00e4:1545  PUSH DS
  00e4:1546  PUSH AX
  00e4:1547  CALLF 0x00e4:1016
  00e4:154c  MOV [0x132],AX
  00e4:154f  CMP AX,-0x1
  00e4:1552  JLE 0x00e4:1587
  00e4:1554  MOV AL,byte ptr [BP + 0x8]
  00e4:1557  LES BX,[0x12e]
  00e4:155b  MOV byte ptr ES:[BX + 0x3],AL
  00e4:155f  MOV AL,[0x170]
  00e4:1562  LES BX,[0x12a]
  00e4:1566  MOV byte ptr ES:[BX + 0xe],AL
  00e4:156a  JMP 0x00e4:1584
  00e4:156c  MOV AL,byte ptr [BP + 0x8]
  00e4:156f  LES BX,[0x126]
  00e4:1573  MOV byte ptr ES:[BX + 0x7],AL
  00e4:1577  JMP 0x00e4:1584
  00e4:1579  MOV AL,byte ptr [BP + 0x8]
  00e4:157c  LES BX,[0x122]
  00e4:1580  MOV byte ptr ES:[BX + 0xf],AL
  00e4:1584  MOV AX,[0x132]
  00e4:1587  POP BP
  00e4:1588  POP DS
  00e4:1589  RETF 0x8

MBASRV_17_APR_84_158c:
  00e4:158c  PUSH DS
  00e4:158d  MOV DS,word ptr CS:[0x0]
  00e4:1592  PUSH BP
  00e4:1593  MOV BP,SP
  00e4:1595  MOV AX,word ptr [BP + 0x10]
  00e4:1598  OR AX,word ptr [BP + 0xe]
  00e4:159b  JNZ 0x00e4:15a2
  00e4:159d  MOV AX,0x105
  00e4:15a0  JMP 0x00e4:15ab
  00e4:15a2  CMP word ptr [BP + 0xc],0x8
  00e4:15a6  JBE 0x00e4:15ae
  00e4:15a8  MOV AX,0xfde1
  00e4:15ab  JMP 0x00e4:1657
  00e4:15ae  LES BX,[BP + 0xe]
  00e4:15b1  LES AX,ES:[BX + 0x28]
  00e4:15b5  MOV [0x13c],AX
  00e4:15b8  MOV word ptr [0x13e],ES
  00e4:15bc  LES BX,[BP + 0xe]
  00e4:15bf  LES AX,ES:[BX + 0x2c]
  00e4:15c3  MOV [0x140],AX
  00e4:15c6  MOV word ptr [0x142],ES
  00e4:15ca  LES BX,[BP + 0xe]
  00e4:15cd  LES BX,ES:[BX + 0x18]
  00e4:15d1  MOV word ptr [0x134],BX
  00e4:15d5  MOV word ptr [0x136],ES
  00e4:15d9  LES AX,ES:[BX + 0x4]
  00e4:15dd  MOV [0x138],AX
  00e4:15e0  MOV word ptr [0x13a],ES
  00e4:15e4  MOV BX,word ptr [BP + 0xc]
  00e4:15e7  SHL BX,0x1
  00e4:15e9  JMP word ptr CS:[BX + 0x15ee]
  00e4:1600  LES BX,[0x140]
  00e4:1604  MOV AL,byte ptr ES:[BX + 0x2]
  00e4:1608  JMP 0x00e4:164e
  00e4:160a  LES BX,[0x13c]
  00e4:160e  MOV AL,byte ptr ES:[BX + 0xc]
  00e4:1612  JMP 0x00e4:164e
  00e4:1614  LES BX,[0x140]
  00e4:1618  MOV AL,byte ptr ES:[BX + 0x5]
  00e4:161c  JMP 0x00e4:164e
  00e4:161e  LES BX,[0x140]
  00e4:1622  MOV AL,byte ptr ES:[BX + 0x6]
  00e4:1626  JMP 0x00e4:164e
  00e4:1628  LES BX,[0x140]
  00e4:162c  MOV AL,byte ptr ES:[BX + 0x4]
  00e4:1630  JMP 0x00e4:164e
  00e4:1632  LES BX,[0x140]
  00e4:1636  MOV AL,byte ptr ES:[BX + 0x3]
  00e4:163a  JMP 0x00e4:164e
  00e4:163c  LES BX,[0x138]
  00e4:1640  MOV AL,byte ptr ES:[BX + 0x7]
  00e4:1644  JMP 0x00e4:164e
  00e4:1646  LES BX,[0x134]
  00e4:164a  MOV AL,byte ptr ES:[BX + 0xf]
  00e4:164e  LES BX,[BP + 0x8]
  00e4:1651  MOV byte ptr ES:[BX],AL
  00e4:1654  MOV AX,0x2
  00e4:1657  POP BP
  00e4:1658  POP DS
  00e4:1659  RETF 0xa

MBASRV_17_APR_84_165c:
  00e4:165c  PUSH DS
  00e4:165d  MOV DS,word ptr CS:[0x0]
  00e4:1662  PUSH BP
  00e4:1663  MOV BP,SP
  00e4:1665  MOV AX,word ptr [BP + 0x14]
  00e4:1668  OR AX,word ptr [BP + 0x12]
  00e4:166b  JNZ 0x00e4:1672
  00e4:166d  MOV AX,0x105
  00e4:1670  JMP 0x00e4:16b4
  00e4:1672  LES BX,[BP + 0x12]
  00e4:1675  PUSH ES
  00e4:1676  PUSH BX
  00e4:1677  LES BX,[BP + 0xe]
  00e4:167a  PUSH ES
  00e4:167b  PUSH BX
  00e4:167c  PUSH word ptr [BP + 0xc]
  00e4:167f  MOV AX,0x146
  00e4:1682  PUSH DS
  00e4:1683  PUSH AX
  00e4:1684  CALLF 0x00e0:07dd
  00e4:1689  MOV [0x14a],AX
  00e4:168c  CMP AX,-0x1
  00e4:168f  JLE 0x00e4:16b4
  00e4:1691  LES BX,[BP + 0x12]
  00e4:1694  PUSH ES
  00e4:1695  PUSH BX
  00e4:1696  LES BX,[0x146]
  00e4:169a  PUSH ES
  00e4:169b  PUSH BX
  00e4:169c  PUSH word ptr [BP + 0xc]
  00e4:169f  LES BX,[BP + 0x8]
  00e4:16a2  PUSH ES
  00e4:16a3  PUSH BX
  00e4:16a4  CALLF 0x00e0:09b7
  00e4:16a9  MOV [0x14a],AX
  00e4:16ac  CMP AX,-0x1
  00e4:16af  JLE 0x00e4:16b4
  00e4:16b1  MOV AX,0x2
  00e4:16b4  POP BP
  00e4:16b5  POP DS
  00e4:16b6  RETF 0xe
