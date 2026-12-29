FUNC 48B5  size=156
48B5:  50                   push ax
48B6:  51                   push cx
48B7:  57                   push di
48B8:  06                   push es
48B9:  55                   push bp
48BA:  52                   push dx
48BB:  53                   push bx
48BC:  1e                   push ds
48BD:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
48C0:  8ed8                 mov ds, ax
48C2:  833e18ae00           cmp word ptr [0xae18], 0
48C7:  7500                 jne L0x48c9
48C9:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
48CC:  8ec0                 mov es, ax
48CE:  8b360cae             mov si, word ptr [0xae0c]
48D2:  0e                   push cs
48D3:  e8beff               call L0x4894
48D6:  8b3e14ae             mov di, word ptr [0xae14]
48DA:  33c9                 xor cx, cx
48DC:  bd1815               mov bp, 0x1518
48DF:  b25a                 mov dl, 0x5a
48E1:  8a840000             mov al, byte ptr [si]
48E5:  46                   inc si
48E6:  3cfe                 cmp al, 0xfe
48E8:  7526                 jne L0x4910
48EA:  8a8c0000             mov cl, byte ptr [si]
48EE:  46                   inc si
48EF:  8a840000             mov al, byte ptr [si]
48F3:  46                   inc si
48F4:  3cff                 cmp al, 0xff
48F6:  7535                 jne L0x492d
48F8:  47                   inc di
48F9:  4d                   dec bp
48FA:  feca                 dec dl
48FC:  80fa00               cmp dl, 0
48FF:  7506                 jne L0x4907
4901:  b25a                 mov dl, 0x5a
4903:  81c7e600             add di, 0xe6
4907:  83fd00               cmp bp, 0
490A:  743c                 je L0x4948
490C:  e2ea                 loop L0x48f8
490E:  ebd1                 jmp L0x48e1
4910:  3cff                 cmp al, 0xff
4912:  7403                 je L0x4917
4914:  268805               mov byte ptr es:[di], al
4917:  47                   inc di
4918:  4d                   dec bp
4919:  feca                 dec dl
491B:  80fa00               cmp dl, 0
491E:  7506                 jne L0x4926
4920:  b25a                 mov dl, 0x5a
4922:  81c7e600             add di, 0xe6
4926:  83fd00               cmp bp, 0
4929:  75b6                 jne L0x48e1
492B:  eb1b                 jmp L0x4948
492D:  268805               mov byte ptr es:[di], al
4930:  47                   inc di
4931:  4d                   dec bp
4932:  feca                 dec dl
4934:  80fa00               cmp dl, 0
4937:  7506                 jne L0x493f
4939:  b25a                 mov dl, 0x5a
493B:  81c7e600             add di, 0xe6
493F:  83fd00               cmp bp, 0
4942:  7404                 je L0x4948
4944:  e2e7                 loop L0x492d
4946:  eb99                 jmp L0x48e1
4948:  1f                   pop ds
4949:  5b                   pop bx
494A:  5a                   pop dx
494B:  5d                   pop bp
494C:  07                   pop es
494D:  5f                   pop di
494E:  59                   pop cx
494F:  58                   pop ax
4950:  cb                   retf 
