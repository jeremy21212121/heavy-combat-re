FUNC 1479  size=143
1479:  50                   push ax
147A:  51                   push cx
147B:  57                   push di
147C:  06                   push es
147D:  55                   push bp
147E:  52                   push dx
147F:  53                   push bx
1480:  1e                   push ds
1481:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1484:  8ed8                 mov ds, ax
1486:  b800a0               mov ax, 0xa000
1489:  8ec0                 mov es, ax
148B:  be0000               mov si, 0
148E:  bfe443               mov di, 0x43e4
1491:  33c9                 xor cx, cx
1493:  bd983a               mov bp, 0x3a98
1496:  b296                 mov dl, 0x96
1498:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
149C:  46                   inc si
149D:  3cfe                 cmp al, 0xfe
149F:  7526                 jne L0x14c7
14A1:  8a8c10a4             mov cl, byte ptr [si - 0x5bf0]
14A5:  46                   inc si
14A6:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
14AA:  46                   inc si
14AB:  3cff                 cmp al, 0xff
14AD:  7535                 jne L0x14e4
14AF:  47                   inc di
14B0:  4d                   dec bp
14B1:  feca                 dec dl
14B3:  80fa00               cmp dl, 0
14B6:  7506                 jne L0x14be
14B8:  b296                 mov dl, 0x96
14BA:  81c7aa00             add di, 0xaa
14BE:  83fd00               cmp bp, 0
14C1:  743c                 je L0x14ff
14C3:  e2ea                 loop L0x14af
14C5:  ebd1                 jmp L0x1498
14C7:  3cff                 cmp al, 0xff
14C9:  7403                 je L0x14ce
14CB:  268805               mov byte ptr es:[di], al
14CE:  47                   inc di
14CF:  4d                   dec bp
14D0:  feca                 dec dl
14D2:  80fa00               cmp dl, 0
14D5:  7506                 jne L0x14dd
14D7:  b296                 mov dl, 0x96
14D9:  81c7aa00             add di, 0xaa
14DD:  83fd00               cmp bp, 0
14E0:  75b6                 jne L0x1498
14E2:  eb1b                 jmp L0x14ff
14E4:  268805               mov byte ptr es:[di], al
14E7:  47                   inc di
14E8:  4d                   dec bp
14E9:  feca                 dec dl
14EB:  80fa00               cmp dl, 0
14EE:  7506                 jne L0x14f6
14F0:  b296                 mov dl, 0x96
14F2:  81c7aa00             add di, 0xaa
14F6:  83fd00               cmp bp, 0
14F9:  7404                 je L0x14ff
14FB:  e2e7                 loop L0x14e4
14FD:  eb99                 jmp L0x1498
14FF:  1f                   pop ds
1500:  5b                   pop bx
1501:  5a                   pop dx
1502:  5d                   pop bp
1503:  07                   pop es
1504:  5f                   pop di
1505:  59                   pop cx
1506:  58                   pop ax
1507:  cb                   retf 
