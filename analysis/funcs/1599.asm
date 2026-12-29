FUNC 1599  size=143
1599:  50                   push ax
159A:  51                   push cx
159B:  57                   push di
159C:  06                   push es
159D:  55                   push bp
159E:  52                   push dx
159F:  53                   push bx
15A0:  1e                   push ds
15A1:  b80555               mov ax, 0x5505  ; RELOC (seg += load_seg)
15A4:  8ed8                 mov ds, ax
15A6:  b800a0               mov ax, 0xa000
15A9:  8ec0                 mov es, ax
15AB:  be0000               mov si, 0
15AE:  bfd643               mov di, 0x43d6
15B1:  33c9                 xor cx, cx
15B3:  bd983a               mov bp, 0x3a98
15B6:  b296                 mov dl, 0x96
15B8:  8a840000             mov al, byte ptr [si]
15BC:  46                   inc si
15BD:  3cfe                 cmp al, 0xfe
15BF:  7526                 jne L0x15e7
15C1:  8a8c0000             mov cl, byte ptr [si]
15C5:  46                   inc si
15C6:  8a840000             mov al, byte ptr [si]
15CA:  46                   inc si
15CB:  3cff                 cmp al, 0xff
15CD:  7535                 jne L0x1604
15CF:  47                   inc di
15D0:  4d                   dec bp
15D1:  feca                 dec dl
15D3:  80fa00               cmp dl, 0
15D6:  7506                 jne L0x15de
15D8:  b296                 mov dl, 0x96
15DA:  81c7aa00             add di, 0xaa
15DE:  83fd00               cmp bp, 0
15E1:  743c                 je L0x161f
15E3:  e2ea                 loop L0x15cf
15E5:  ebd1                 jmp L0x15b8
15E7:  3cff                 cmp al, 0xff
15E9:  7403                 je L0x15ee
15EB:  268805               mov byte ptr es:[di], al
15EE:  47                   inc di
15EF:  4d                   dec bp
15F0:  feca                 dec dl
15F2:  80fa00               cmp dl, 0
15F5:  7506                 jne L0x15fd
15F7:  b296                 mov dl, 0x96
15F9:  81c7aa00             add di, 0xaa
15FD:  83fd00               cmp bp, 0
1600:  75b6                 jne L0x15b8
1602:  eb1b                 jmp L0x161f
1604:  268805               mov byte ptr es:[di], al
1607:  47                   inc di
1608:  4d                   dec bp
1609:  feca                 dec dl
160B:  80fa00               cmp dl, 0
160E:  7506                 jne L0x1616
1610:  b296                 mov dl, 0x96
1612:  81c7aa00             add di, 0xaa
1616:  83fd00               cmp bp, 0
1619:  7404                 je L0x161f
161B:  e2e7                 loop L0x1604
161D:  eb99                 jmp L0x15b8
161F:  1f                   pop ds
1620:  5b                   pop bx
1621:  5a                   pop dx
1622:  5d                   pop bp
1623:  07                   pop es
1624:  5f                   pop di
1625:  59                   pop cx
1626:  58                   pop ax
1627:  cb                   retf 
