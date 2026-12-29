FUNC 4366  size=189
4366:  50                   push ax
4367:  51                   push cx
4368:  57                   push di
4369:  06                   push es
436A:  55                   push bp
436B:  52                   push dx
436C:  53                   push bx
436D:  1e                   push ds
436E:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
4371:  8ed8                 mov ds, ax
4373:  b8c535               mov ax, 0x35c5  ; RELOC (seg += load_seg)
4376:  8ec0                 mov es, ax
4378:  8b3666f6             mov si, word ptr [0xf666]
437C:  0e                   push cs
437D:  e876fd               call L0x40f6
4380:  8b3e4af6             mov di, word ptr [0xf64a]
4384:  a18cf6               mov ax, word ptr [0xf68c]
4387:  83e007               and ax, 7
438A:  8bc8                 mov cx, ax
438C:  83e101               and cx, 1
438F:  83f900               cmp cx, 0
4392:  750c                 jne L0x43a0
4394:  83f800               cmp ax, 0
4397:  7413                 je L0x43ac
4399:  81ef4001             sub di, 0x140
439D:  48                   dec ax
439E:  ebf4                 jmp L0x4394
43A0:  83f800               cmp ax, 0
43A3:  7407                 je L0x43ac
43A5:  81c74001             add di, 0x140
43A9:  48                   dec ax
43AA:  ebf4                 jmp L0x43a0
43AC:  33c9                 xor cx, cx
43AE:  bd1815               mov bp, 0x1518
43B1:  b25a                 mov dl, 0x5a
43B3:  8a840000             mov al, byte ptr [si]
43B7:  46                   inc si
43B8:  3cfe                 cmp al, 0xfe
43BA:  7526                 jne L0x43e2
43BC:  8a8c0000             mov cl, byte ptr [si]
43C0:  46                   inc si
43C1:  8a840000             mov al, byte ptr [si]
43C5:  46                   inc si
43C6:  3cff                 cmp al, 0xff
43C8:  7535                 jne L0x43ff
43CA:  47                   inc di
43CB:  4d                   dec bp
43CC:  feca                 dec dl
43CE:  80fa00               cmp dl, 0
43D1:  7506                 jne L0x43d9
43D3:  b25a                 mov dl, 0x5a
43D5:  81c7e600             add di, 0xe6
43D9:  83fd00               cmp bp, 0
43DC:  743c                 je L0x441a
43DE:  e2ea                 loop L0x43ca
43E0:  ebd1                 jmp L0x43b3
43E2:  3cff                 cmp al, 0xff
43E4:  7403                 je L0x43e9
43E6:  268805               mov byte ptr es:[di], al
43E9:  47                   inc di
43EA:  4d                   dec bp
43EB:  feca                 dec dl
43ED:  80fa00               cmp dl, 0
43F0:  7506                 jne L0x43f8
43F2:  b25a                 mov dl, 0x5a
43F4:  81c7e600             add di, 0xe6
43F8:  83fd00               cmp bp, 0
43FB:  75b6                 jne L0x43b3
43FD:  eb1b                 jmp L0x441a
43FF:  268805               mov byte ptr es:[di], al
4402:  47                   inc di
4403:  4d                   dec bp
4404:  feca                 dec dl
4406:  80fa00               cmp dl, 0
4409:  7506                 jne L0x4411
440B:  b25a                 mov dl, 0x5a
440D:  81c7e600             add di, 0xe6
4411:  83fd00               cmp bp, 0
4414:  7404                 je L0x441a
4416:  e2e7                 loop L0x43ff
4418:  eb99                 jmp L0x43b3
441A:  1f                   pop ds
441B:  5b                   pop bx
441C:  5a                   pop dx
441D:  5d                   pop bp
441E:  07                   pop es
441F:  5f                   pop di
4420:  59                   pop cx
4421:  58                   pop ax
4422:  cb                   retf 
