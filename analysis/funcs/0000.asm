FUNC 0000  size=1391
0000:  90                   nop 
0001:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
0004:  8ed8                 mov ds, ax
0006:  33f6                 xor si, si
0008:  bfdc05               mov di, 0x5dc
000B:  ba2be7               mov dx, 0xe72b
000E:  0e                   push cs
000F:  e8d564               call L0x64e7
0012:  b88d63               mov ax, 0x638d  ; RELOC (seg += load_seg)
0015:  8ed8                 mov ds, ax
0017:  33f6                 xor si, si
0019:  bf0000               mov di, 0
001C:  baf9fb               mov dx, 0xfbf9
001F:  0e                   push cs
0020:  e8c464               call L0x64e7
0023:  33f6                 xor si, si
0025:  bf986c               mov di, 0x6c98
0028:  ba1cfc               mov dx, 0xfc1c
002B:  0e                   push cs
002C:  e8b864               call L0x64e7
002F:  33f6                 xor si, si
0031:  bfb4dc               mov di, 0xdcb4
0034:  baa1fc               mov dx, 0xfca1
0037:  0e                   push cs
0038:  e8ac64               call L0x64e7
003B:  b86073               mov ax, 0x7360  ; RELOC (seg += load_seg)
003E:  8ed8                 mov ds, ax
0040:  33f6                 xor si, si
0042:  bf0000               mov di, 0
0045:  ba0e97               mov dx, 0x970e
0048:  0e                   push cs
0049:  e89b64               call L0x64e7
004C:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
004F:  8ed8                 mov ds, ax
0051:  be0000               mov si, 0
0054:  bf30f2               mov di, 0xf230
0057:  ba84f8               mov dx, 0xf884
005A:  0e                   push cs
005B:  e88964               call L0x64e7
005E:  b91700               mov cx, 0x17
0061:  be0000               mov si, 0
0064:  8a8430f2             mov al, byte ptr [si - 0xdd0]
0068:  888492f9             mov byte ptr [si - 0x66e], al
006C:  46                   inc si
006D:  e2f5                 loop L0x64
006F:  be0000               mov si, 0
0072:  bf30f2               mov di, 0xf230
0075:  ba8ef8               mov dx, 0xf88e
0078:  0e                   push cs
0079:  e86b64               call L0x64e7
007C:  b91700               mov cx, 0x17
007F:  be0000               mov si, 0
0082:  8a8430f2             mov al, byte ptr [si - 0xdd0]
0086:  8884a9f9             mov byte ptr [si - 0x657], al
008A:  46                   inc si
008B:  e2f5                 loop L0x82
008D:  be0000               mov si, 0
0090:  bf30f2               mov di, 0xf230
0093:  ba98f8               mov dx, 0xf898
0096:  0e                   push cs
0097:  e84d64               call L0x64e7
009A:  b91700               mov cx, 0x17
009D:  be0000               mov si, 0
00A0:  8a8430f2             mov al, byte ptr [si - 0xdd0]
00A4:  8884c0f9             mov byte ptr [si - 0x640], al
00A8:  46                   inc si
00A9:  e2f5                 loop L0xa0
00AB:  be0000               mov si, 0
00AE:  bf30f2               mov di, 0xf230
00B1:  baa2f8               mov dx, 0xf8a2
00B4:  0e                   push cs
00B5:  e82f64               call L0x64e7
00B8:  b91700               mov cx, 0x17
00BB:  be0000               mov si, 0
00BE:  8a8430f2             mov al, byte ptr [si - 0xdd0]
00C2:  8884d7f9             mov byte ptr [si - 0x629], al
00C6:  46                   inc si
00C7:  e2f5                 loop L0xbe
00C9:  be0000               mov si, 0
00CC:  bf30f2               mov di, 0xf230
00CF:  ba7cf8               mov dx, 0xf87c
00D2:  0e                   push cs
00D3:  e81164               call L0x64e7
00D6:  33f6                 xor si, si
00D8:  bf0000               mov di, 0
00DB:  ba16f8               mov dx, 0xf816
00DE:  0e                   push cs
00DF:  e80564               call L0x64e7
00E2:  892e5dfa             mov word ptr [0xfa5d], bp
00E6:  be0200               mov si, 2
00E9:  bf10a4               mov di, 0xa410
00EC:  ba63f8               mov dx, 0xf863
00EF:  0e                   push cs
00F0:  e8f463               call L0x64e7
00F3:  c70618fa0000         mov word ptr [0xfa18], 0
00F9:  8bfd                 mov di, bp
00FB:  893e1afa             mov word ptr [0xfa1a], di
00FF:  be0200               mov si, 2
0102:  81c710a4             add di, 0xa410
0106:  ba6cf8               mov dx, 0xf86c
0109:  0e                   push cs
010A:  e8da63               call L0x64e7
010D:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0110:  8ed8                 mov ds, ax
0112:  be0000               mov si, 0
0115:  bf0000               mov di, 0
0118:  ba88f4               mov dx, 0xf488
011B:  0e                   push cs
011C:  e8c863               call L0x64e7
011F:  eb00                 jmp L0x121
0121:  90                   nop 
0122:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
0125:  8ed8                 mov ds, ax
0127:  be0000               mov si, 0
012A:  bf0000               mov di, 0
012D:  ba0cad               mov dx, 0xad0c
0130:  0e                   push cs
0131:  e8b363               call L0x64e7
0134:  be0000               mov si, 0
0137:  bff8a7               mov di, 0xa7f8
013A:  ba12ad               mov dx, 0xad12
013D:  0e                   push cs
013E:  e8a663               call L0x64e7
0141:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
0144:  8ed8                 mov ds, ax
0146:  1e                   push ds
0147:  6848e7               push 0xe748
014A:  1e                   push ds
014B:  6858e7               push 0xe758
014E:  9a8610f406           lcall L0x6f4, 0x1086  ; RELOC (seg += load_seg)
0153:  1e                   push ds
0154:  6858e7               push 0xe758
0157:  1e                   push ds
0158:  6898e7               push 0xe798
015B:  9a1805f406           lcall L0x6f4, 0x518  ; RELOC (seg += load_seg)
0160:  b8be00               mov ax, 0xbe
0163:  50                   push ax
0164:  9af408f406           lcall L0x6f4, 0x8f4  ; RELOC (seg += load_seg)
0169:  b80200               mov ax, 2
016C:  50                   push ax
016D:  9a9c006608           lcall L0x866, 0x9c  ; RELOC (seg += load_seg)
0172:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
0175:  8ed8                 mov ds, ax
0177:  be0000               mov si, 0
017A:  bad1fa               mov dx, 0xfad1
017D:  bfdbfa               mov di, 0xfadb
0180:  0e                   push cs
0181:  e86363               call L0x64e7
0184:  bf0100               mov di, 1
0187:  8a85dbfa             mov al, byte ptr [di - 0x525]
018B:  c606e0fa00           mov byte ptr [0xfae0], 0
0190:  3c01                 cmp al, 1
0192:  7508                 jne L0x19c
0194:  c606e0fa01           mov byte ptr [0xfae0], 1
0199:  e92701               jmp L0x2c3
019C:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
019F:  8ed8                 mov ds, ax
01A1:  0e                   push cs
01A2:  e82363               call L0x64c8
01A5:  0e                   push cs
01A6:  e82763               call L0x64d0
01A9:  c70659fa0300         mov word ptr [0xfa59], 3
01AF:  0e                   push cs
01B0:  e85a62               call L0x640d
01B3:  bae1fa               mov dx, 0xfae1
01B6:  0e                   push cs
01B7:  e86b62               call L0x6425
01BA:  c70659fa0302         mov word ptr [0xfa59], 0x203
01C0:  0e                   push cs
01C1:  e84962               call L0x640d
01C4:  ba0ffb               mov dx, 0xfb0f
01C7:  0e                   push cs
01C8:  e85a62               call L0x6425
01CB:  bb0000               mov bx, 0
01CE:  c70659fa3b02         mov word ptr [0xfa59], 0x23b
01D4:  32e4                 xor ah, ah
01D6:  cd16                 int 0x16
01D8:  80fc01               cmp ah, 1
01DB:  7503                 jne L0x1e0
01DD:  e9e300               jmp L0x2c3
01E0:  3c08                 cmp al, 8
01E2:  752c                 jne L0x210
01E4:  b200                 mov dl, 0
01E6:  8897ccfb             mov byte ptr [bx - 0x434], dl
01EA:  0e                   push cs
01EB:  e85062               call L0x643e
01EE:  83fb00               cmp bx, 0
01F1:  750c                 jne L0x1ff
01F3:  c70659fa3b02         mov word ptr [0xfa59], 0x23b
01F9:  0e                   push cs
01FA:  e81062               call L0x640d
01FD:  ebd5                 jmp L0x1d4
01FF:  8b1659fa             mov dx, word ptr [0xfa59]
0203:  feca                 dec dl
0205:  891659fa             mov word ptr [0xfa59], dx
0209:  0e                   push cs
020A:  e80062               call L0x640d
020D:  4b                   dec bx
020E:  ebc4                 jmp L0x1d4
0210:  3c0d                 cmp al, 0xd
0212:  741c                 je L0x230
0214:  83fb06               cmp bx, 6
0217:  73bb                 jae L0x1d4
0219:  8ad0                 mov dl, al
021B:  0e                   push cs
021C:  e81f62               call L0x643e
021F:  8887ccfb             mov byte ptr [bx - 0x434], al
0223:  43                   inc bx
0224:  8b1659fa             mov dx, word ptr [0xfa59]
0228:  fec2                 inc dl
022A:  891659fa             mov word ptr [0xfa59], dx
022E:  eba4                 jmp L0x1d4
0230:  be0000               mov si, 0
0233:  bf0000               mov di, 0
0236:  8aa4ccfb             mov ah, byte ptr [si - 0x434]
023A:  8a85d3fb             mov al, byte ptr [di - 0x42d]
023E:  46                   inc si
023F:  47                   inc di
0240:  83ff07               cmp di, 7
0243:  7406                 je L0x24b
0245:  38c4                 cmp ah, al
0247:  74ed                 je L0x236
0249:  eb41                 jmp L0x28c
024B:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
024E:  8ed8                 mov ds, ax
0250:  bad1fa               mov dx, 0xfad1
0253:  33c9                 xor cx, cx
0255:  b43c                 mov ah, 0x3c
0257:  cd21                 int 0x21
0259:  93                   xchg bx, ax
025A:  b90200               mov cx, 2
025D:  baddfa               mov dx, 0xfadd
0260:  b440                 mov ah, 0x40
0262:  cd21                 int 0x21
0264:  b43e                 mov ah, 0x3e
0266:  cd21                 int 0x21
0268:  c606e0fa01           mov byte ptr [0xfae0], 1
026D:  0e                   push cs
026E:  e85762               call L0x64c8
0271:  0e                   push cs
0272:  e85b62               call L0x64d0
0275:  c70659fa0200         mov word ptr [0xfa59], 2
027B:  0e                   push cs
027C:  e88e61               call L0x640d
027F:  bab0fb               mov dx, 0xfbb0
0282:  0e                   push cs
0283:  e89f61               call L0x6425
0286:  32e4                 xor ah, ah
0288:  cd16                 int 0x16
028A:  eb37                 jmp L0x2c3
028C:  90                   nop 
028D:  0e                   push cs
028E:  e83762               call L0x64c8
0291:  0e                   push cs
0292:  e83b62               call L0x64d0
0295:  c70659fa0200         mov word ptr [0xfa59], 2
029B:  0e                   push cs
029C:  e86e61               call L0x640d
029F:  ba48fb               mov dx, 0xfb48
02A2:  0e                   push cs
02A3:  e87f61               call L0x6425
02A6:  c70659fa0202         mov word ptr [0xfa59], 0x202
02AC:  0e                   push cs
02AD:  e85d61               call L0x640d
02B0:  ba79fb               mov dx, 0xfb79
02B3:  0e                   push cs
02B4:  e86e61               call L0x6425
02B7:  32e4                 xor ah, ah
02B9:  cd16                 int 0x16
02BB:  80fc01               cmp ah, 1
02BE:  7403                 je L0x2c3
02C0:  e9d9fe               jmp L0x19c
02C3:  90                   nop 
02C4:  b700                 mov bh, 0
02C6:  b300                 mov bl, 0
02C8:  b403                 mov ah, 3
02CA:  b005                 mov al, 5
02CC:  cd16                 int 0x16
02CE:  0e                   push cs
02CF:  e8b761               call L0x6489
02D2:  0e                   push cs
02D3:  e84962               call L0x651f
02D6:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
02D9:  8ed8                 mov ds, ax
02DB:  c70614fa0100         mov word ptr [0xfa14], 1
02E1:  0e                   push cs
02E2:  e8da14               call L0x17bf
02E5:  833e10fa00           cmp word ptr [0xfa10], 0
02EA:  0f854f02             jne L0x53d
02EE:  0e                   push cs
02EF:  e8490d               call L0x103b
02F2:  833e14fa00           cmp word ptr [0xfa14], 0
02F7:  7514                 jne L0x30d
02F9:  0e                   push cs
02FA:  e84b1d               call L0x2048
02FD:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
0300:  8ed8                 mov ds, ax
0302:  c706f0ad0600         mov word ptr [0xadf0], 6
0308:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
030B:  8ed8                 mov ds, ax
030D:  33f6                 xor si, si
030F:  bf0000               mov di, 0
0312:  ba16f8               mov dx, 0xf816
0315:  0e                   push cs
0316:  e8ce61               call L0x64e7
0319:  0e                   push cs
031A:  e85d62               call L0x657a
031D:  0e                   push cs
031E:  e86633               call L0x3687
0321:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
0324:  8ed8                 mov ds, ax
0326:  90                   nop 
0327:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
032A:  8ed8                 mov ds, ax
032C:  833e57fa00           cmp word ptr [0xfa57], 0
0331:  0f84a800             je L0x3dd
0335:  0e                   push cs
0336:  e8e562               call L0x661e
0339:  833e57fa03           cmp word ptr [0xfa57], 3
033E:  74f5                 je L0x335
0340:  0e                   push cs
0341:  e88013               call L0x16c4
0344:  0e                   push cs
0345:  e8d662               call L0x661e
0348:  b401                 mov ah, 1
034A:  cd16                 int 0x16
034C:  7539                 jne L0x387
034E:  833e57fa01           cmp word ptr [0xfa57], 1
0353:  75ef                 jne L0x344
0355:  b2ff                 mov dl, 0xff
0357:  0e                   push cs
0358:  e8e162               call L0x663c
035B:  b2ff                 mov dl, 0xff
035D:  0e                   push cs
035E:  e8db62               call L0x663c
0361:  b2ff                 mov dl, 0xff
0363:  0e                   push cs
0364:  e8d562               call L0x663c
0367:  b2ff                 mov dl, 0xff
0369:  0e                   push cs
036A:  e8cf62               call L0x663c
036D:  b400                 mov ah, 0
036F:  cd16                 int 0x16
0371:  803ee0fa00           cmp byte ptr [0xfae0], 0
0376:  750c                 jne L0x384
0378:  0e                   push cs
0379:  e8d60f               call L0x1352
037C:  0e                   push cs
037D:  e84413               call L0x16c4
0380:  b400                 mov ah, 0
0382:  cd16                 int 0x16
0384:  e94fff               jmp L0x2d6
0387:  b400                 mov ah, 0
0389:  cd16                 int 0x16
038B:  0e                   push cs
038C:  e8d860               call L0x6467
038F:  0e                   push cs
0390:  e88d1a               call L0x1e20
0393:  a14dfa               mov ax, word ptr [0xfa4d]
0396:  a351fa               mov word ptr [0xfa51], ax
0399:  c70645fa0000         mov word ptr [0xfa45], 0
039F:  0e                   push cs
03A0:  e85019               call L0x1cf3
03A3:  0e                   push cs
03A4:  e89e60               call L0x6445
03A7:  b2ff                 mov dl, 0xff
03A9:  0e                   push cs
03AA:  e88f62               call L0x663c
03AD:  b2ff                 mov dl, 0xff
03AF:  0e                   push cs
03B0:  e88962               call L0x663c
03B3:  b2ff                 mov dl, 0xff
03B5:  0e                   push cs
03B6:  e88362               call L0x663c
03B9:  b2ff                 mov dl, 0xff
03BB:  0e                   push cs
03BC:  e87d62               call L0x663c
03BF:  0e                   push cs
03C0:  e80113               call L0x16c4
03C3:  b400                 mov ah, 0
03C5:  cd16                 int 0x16
03C7:  803ee0fa00           cmp byte ptr [0xfae0], 0
03CC:  750c                 jne L0x3da
03CE:  0e                   push cs
03CF:  e8800f               call L0x1352
03D2:  b400                 mov ah, 0
03D4:  0e                   push cs
03D5:  e8ec12               call L0x16c4
03D8:  cd16                 int 0x16
03DA:  e9f9fe               jmp L0x2d6
03DD:  833e14fa00           cmp word ptr [0xfa14], 0
03E2:  752d                 jne L0x411
03E4:  b401                 mov ah, 1
03E6:  cd16                 int 0x16
03E8:  7503                 jne L0x3ed
03EA:  e99500               jmp L0x482
03ED:  90                   nop 
03EE:  b400                 mov ah, 0
03F0:  cd16                 int 0x16
03F2:  80fc01               cmp ah, 1
03F5:  0f858900             jne L0x482
03F9:  803ee0fa00           cmp byte ptr [0xfae0], 0
03FE:  0f85d4fe             jne L0x2d6
0402:  0e                   push cs
0403:  e84c0f               call L0x1352
0406:  0e                   push cs
0407:  e8ba12               call L0x16c4
040A:  b400                 mov ah, 0
040C:  cd16                 int 0x16
040E:  e9c5fe               jmp L0x2d6
0411:  a145fa               mov ax, word ptr [0xfa45]
0414:  83e003               and ax, 3
0417:  83f800               cmp ax, 0
041A:  7519                 jne L0x435
041C:  06                   push es
041D:  b84000               mov ax, 0x40
0420:  8ec0                 mov es, ax
0422:  26a01700             mov al, byte ptr es:[0x17]
0426:  8ae0                 mov ah, al
0428:  2404                 and al, 4
042A:  a255fa               mov byte ptr [0xfa55], al
042D:  80e408               and ah, 8
0430:  882656fa             mov byte ptr [0xfa56], ah
0434:  07                   pop es
0435:  b401                 mov ah, 1
0437:  cd16                 int 0x16
0439:  7508                 jne L0x443
043B:  c6065ffa00           mov byte ptr [0xfa5f], 0
0440:  e9d200               jmp L0x515
0443:  90                   nop 
0444:  b400                 mov ah, 0
0446:  cd16                 int 0x16
0448:  80fc01               cmp ah, 1
044B:  750d                 jne L0x45a
044D:  0e                   push cs
044E:  e86801               call L0x5b9
0451:  83f801               cmp ax, 1
0454:  0f847efe             je L0x2d6
0458:  eb28                 jmp L0x482
045A:  80fc19               cmp ah, 0x19
045D:  7509                 jne L0x468
045F:  c70612fa0100         mov word ptr [0xfa12], 1
0465:  e9b700               jmp L0x51f
0468:  80fc48               cmp ah, 0x48
046B:  7411                 je L0x47e
046D:  80fc4b               cmp ah, 0x4b
0470:  740c                 je L0x47e
0472:  80fc4d               cmp ah, 0x4d
0475:  7407                 je L0x47e
0477:  80fc50               cmp ah, 0x50
047A:  0f859700             jne L0x515
047E:  88265ffa             mov byte ptr [0xfa5f], ah
0482:  90                   nop 
0483:  8a365ffa             mov dh, byte ptr [0xfa5f]
0487:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
048A:  8ed8                 mov ds, ax
048C:  833e1cae01           cmp word ptr [0xae1c], 1
0491:  7549                 jne L0x4dc
0493:  80fe50               cmp dh, 0x50
0496:  7506                 jne L0x49e
0498:  0e                   push cs
0499:  e89648               call L0x4d32
049C:  eb76                 jmp L0x514
049E:  80fe4b               cmp dh, 0x4b
04A1:  751a                 jne L0x4bd
04A3:  833e16ae00           cmp word ptr [0xae16], 0
04A8:  7506                 jne L0x4b0
04AA:  0e                   push cs
04AB:  e8a245               call L0x4a50
04AE:  eb64                 jmp L0x514
04B0:  833e16ae01           cmp word ptr [0xae16], 1
04B5:  755d                 jne L0x514
04B7:  0e                   push cs
04B8:  e85345               call L0x4a0e
04BB:  eb57                 jmp L0x514
04BD:  80fe4d               cmp dh, 0x4d
04C0:  7552                 jne L0x514
04C2:  833e16ae00           cmp word ptr [0xae16], 0
04C7:  7506                 jne L0x4cf
04C9:  0e                   push cs
04CA:  e89d45               call L0x4a6a
04CD:  eb45                 jmp L0x514
04CF:  833e16ae01           cmp word ptr [0xae16], 1
04D4:  753e                 jne L0x514
04D6:  0e                   push cs
04D7:  e85545               call L0x4a2f
04DA:  eb38                 jmp L0x514
04DC:  833e1cae00           cmp word ptr [0xae1c], 0
04E1:  7531                 jne L0x514
04E3:  833e1eae00           cmp word ptr [0xae1e], 0
04E8:  752a                 jne L0x514
04EA:  80fe48               cmp dh, 0x48
04ED:  750f                 jne L0x4fe
04EF:  0e                   push cs
04F0:  e88c47               call L0x4c7f
04F3:  a110ae               mov ax, word ptr [0xae10]
04F6:  83c01e               add ax, 0x1e
04F9:  a300ae               mov word ptr [0xae00], ax
04FC:  eb16                 jmp L0x514
04FE:  80fe4b               cmp dh, 0x4b
0501:  7506                 jne L0x509
0503:  0e                   push cs
0504:  e85843               call L0x485f
0507:  eb0b                 jmp L0x514
0509:  80fe4d               cmp dh, 0x4d
050C:  7506                 jne L0x514
050E:  0e                   push cs
050F:  e86743               call L0x4879
0512:  eb00                 jmp L0x514
0514:  90                   nop 
0515:  90                   nop 
0516:  0e                   push cs
0517:  e80461               call L0x661e
051A:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
051D:  8ed8                 mov ds, ax
051F:  90                   nop 
0520:  833e12fa00           cmp word ptr [0xfa12], 0
0525:  7412                 je L0x539
0527:  0e                   push cs
0528:  e8e160               call L0x660c
052B:  0e                   push cs
052C:  e8f910               call L0x1628
052F:  b400                 mov ah, 0
0531:  cd16                 int 0x16
0533:  c70612fa0000         mov word ptr [0xfa12], 0
0539:  90                   nop 
053A:  e9e9fd               jmp L0x326
053D:  90                   nop 
053E:  9a900ff406           lcall L0x6f4, 0xf90  ; RELOC (seg += load_seg)
0543:  9a67006608           lcall L0x866, 0x67  ; RELOC (seg += load_seg)
0548:  9a4a07f406           lcall L0x6f4, 0x74a  ; RELOC (seg += load_seg)
054D:  0e                   push cs
054E:  e8775f               call L0x64c8
0551:  0e                   push cs
0552:  e87b5f               call L0x64d0
0555:  b8004c               mov ax, 0x4c00
0558:  cd21                 int 0x21
055A:  50                   push ax
055B:  52                   push dx
055C:  1e                   push ds
055D:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
0560:  8ed8                 mov ds, ax
0562:  1e                   push ds
0563:  68a8e7               push 0xe7a8
0566:  9a9609f406           lcall L0x6f4, 0x996  ; RELOC (seg += load_seg)
056B:  1f                   pop ds
056C:  5a                   pop dx
056D:  58                   pop ax
056E:  cb                   retf 
