FUNC 1508  size=145
1508:  50                   push ax
1509:  51                   push cx
150A:  57                   push di
150B:  06                   push es
150C:  55                   push bp
150D:  52                   push dx
150E:  53                   push bx
150F:  1e                   push ds
1510:  b8ae0b               mov ax, 0xbae  ; RELOC (seg += load_seg)
1513:  8ed8                 mov ds, ax
1515:  b800a0               mov ax, 0xa000
1518:  8ec0                 mov es, ax
151A:  8b360cfa             mov si, word ptr [0xfa0c]
151E:  8b3e0efa             mov di, word ptr [0xfa0e]
1522:  33c9                 xor cx, cx
1524:  bd7206               mov bp, 0x672
1527:  b232                 mov dl, 0x32
1529:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
152D:  46                   inc si
152E:  3cfe                 cmp al, 0xfe
1530:  7526                 jne L0x1558
1532:  8a8c10a4             mov cl, byte ptr [si - 0x5bf0]
1536:  46                   inc si
1537:  8a8410a4             mov al, byte ptr [si - 0x5bf0]
153B:  46                   inc si
153C:  3cff                 cmp al, 0xff
153E:  7535                 jne L0x1575
1540:  47                   inc di
1541:  4d                   dec bp
1542:  feca                 dec dl
1544:  80fa00               cmp dl, 0
1547:  7506                 jne L0x154f
1549:  b232                 mov dl, 0x32
154B:  81c70e01             add di, 0x10e
154F:  83fd00               cmp bp, 0
1552:  743c                 je L0x1590
1554:  e2ea                 loop L0x1540
1556:  ebd1                 jmp L0x1529
1558:  3cff                 cmp al, 0xff
155A:  7403                 je L0x155f
155C:  268805               mov byte ptr es:[di], al
155F:  47                   inc di
1560:  4d                   dec bp
1561:  feca                 dec dl
1563:  80fa00               cmp dl, 0
1566:  7506                 jne L0x156e
1568:  b232                 mov dl, 0x32
156A:  81c70e01             add di, 0x10e
156E:  83fd00               cmp bp, 0
1571:  75b6                 jne L0x1529
1573:  eb1b                 jmp L0x1590
1575:  268805               mov byte ptr es:[di], al
1578:  47                   inc di
1579:  4d                   dec bp
157A:  feca                 dec dl
157C:  80fa00               cmp dl, 0
157F:  7506                 jne L0x1587
1581:  b232                 mov dl, 0x32
1583:  81c70e01             add di, 0x10e
1587:  83fd00               cmp bp, 0
158A:  7404                 je L0x1590
158C:  e2e7                 loop L0x1575
158E:  eb99                 jmp L0x1529
1590:  1f                   pop ds
1591:  5b                   pop bx
1592:  5a                   pop dx
1593:  5d                   pop bp
1594:  07                   pop es
1595:  5f                   pop di
1596:  59                   pop cx
1597:  58                   pop ax
1598:  cb                   retf 
