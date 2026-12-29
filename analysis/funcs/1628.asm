FUNC 1628  size=156
1628:  50                   push ax
1629:  51                   push cx
162A:  57                   push di
162B:  06                   push es
162C:  55                   push bp
162D:  52                   push dx
162E:  53                   push bx
162F:  1e                   push ds
1630:  b8e07c               mov ax, 0x7ce0  ; RELOC (seg += load_seg)
1633:  8ed8                 mov ds, ax
1635:  be0200               mov si, 2
1638:  bf4015               mov di, 0x1540
163B:  ba7030               mov dx, 0x3070
163E:  0e                   push cs
163F:  e8a54e               call L0x64e7
1642:  b800a0               mov ax, 0xa000
1645:  8ec0                 mov es, ax
1647:  be0000               mov si, 0
164A:  bfd648               mov di, 0x48d6
164D:  33c9                 xor cx, cx
164F:  bd9411               mov bp, 0x1194
1652:  b296                 mov dl, 0x96
1654:  8a844015             mov al, byte ptr [si + 0x1540]
1658:  46                   inc si
1659:  3cfe                 cmp al, 0xfe
165B:  7526                 jne L0x1683
165D:  8a8c4015             mov cl, byte ptr [si + 0x1540]
1661:  46                   inc si
1662:  8a844015             mov al, byte ptr [si + 0x1540]
1666:  46                   inc si
1667:  3cff                 cmp al, 0xff
1669:  7535                 jne L0x16a0
166B:  47                   inc di
166C:  4d                   dec bp
166D:  feca                 dec dl
166F:  80fa00               cmp dl, 0
1672:  7506                 jne L0x167a
1674:  b296                 mov dl, 0x96
1676:  81c7aa00             add di, 0xaa
167A:  83fd00               cmp bp, 0
167D:  743c                 je L0x16bb
167F:  e2ea                 loop L0x166b
1681:  ebd1                 jmp L0x1654
1683:  3cff                 cmp al, 0xff
1685:  7403                 je L0x168a
1687:  268805               mov byte ptr es:[di], al
168A:  47                   inc di
168B:  4d                   dec bp
168C:  feca                 dec dl
168E:  80fa00               cmp dl, 0
1691:  7506                 jne L0x1699
1693:  b296                 mov dl, 0x96
1695:  81c7aa00             add di, 0xaa
1699:  83fd00               cmp bp, 0
169C:  75b6                 jne L0x1654
169E:  eb1b                 jmp L0x16bb
16A0:  268805               mov byte ptr es:[di], al
16A3:  47                   inc di
16A4:  4d                   dec bp
16A5:  feca                 dec dl
16A7:  80fa00               cmp dl, 0
16AA:  7506                 jne L0x16b2
16AC:  b296                 mov dl, 0x96
16AE:  81c7aa00             add di, 0xaa
16B2:  83fd00               cmp bp, 0
16B5:  7404                 je L0x16bb
16B7:  e2e7                 loop L0x16a0
16B9:  eb99                 jmp L0x1654
16BB:  1f                   pop ds
16BC:  5b                   pop bx
16BD:  5a                   pop dx
16BE:  5d                   pop bp
16BF:  07                   pop es
16C0:  5f                   pop di
16C1:  59                   pop cx
16C2:  58                   pop ax
16C3:  cb                   retf 
