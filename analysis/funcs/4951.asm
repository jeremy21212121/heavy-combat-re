FUNC 4951  size=189
4951:  50                   push ax
4952:  51                   push cx
4953:  57                   push di
4954:  06                   push es
4955:  55                   push bp
4956:  52                   push dx
4957:  53                   push bx
4958:  1e                   push ds
4959:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
495C:  8ed8                 mov ds, ax
495E:  b8c535               mov ax, 0x35c5  ; RELOC (seg += load_seg)
4961:  8ec0                 mov es, ax
4963:  8b360cae             mov si, word ptr [0xae0c]
4967:  0e                   push cs
4968:  e829ff               call L0x4894
496B:  8b3e14ae             mov di, word ptr [0xae14]
496F:  a1b6ad               mov ax, word ptr [0xadb6]
4972:  83e007               and ax, 7
4975:  8bc8                 mov cx, ax
4977:  83e101               and cx, 1
497A:  83f900               cmp cx, 0
497D:  750c                 jne L0x498b
497F:  83f800               cmp ax, 0
4982:  7413                 je L0x4997
4984:  81ef4001             sub di, 0x140
4988:  48                   dec ax
4989:  ebf4                 jmp L0x497f
498B:  83f800               cmp ax, 0
498E:  7407                 je L0x4997
4990:  81c74001             add di, 0x140
4994:  48                   dec ax
4995:  ebf4                 jmp L0x498b
4997:  33c9                 xor cx, cx
4999:  bd1815               mov bp, 0x1518
499C:  b25a                 mov dl, 0x5a
499E:  8a840000             mov al, byte ptr [si]
49A2:  46                   inc si
49A3:  3cfe                 cmp al, 0xfe
49A5:  7526                 jne L0x49cd
49A7:  8a8c0000             mov cl, byte ptr [si]
49AB:  46                   inc si
49AC:  8a840000             mov al, byte ptr [si]
49B0:  46                   inc si
49B1:  3cff                 cmp al, 0xff
49B3:  7535                 jne L0x49ea
49B5:  47                   inc di
49B6:  4d                   dec bp
49B7:  feca                 dec dl
49B9:  80fa00               cmp dl, 0
49BC:  7506                 jne L0x49c4
49BE:  b25a                 mov dl, 0x5a
49C0:  81c7e600             add di, 0xe6
49C4:  83fd00               cmp bp, 0
49C7:  743c                 je L0x4a05
49C9:  e2ea                 loop L0x49b5
49CB:  ebd1                 jmp L0x499e
49CD:  3cff                 cmp al, 0xff
49CF:  7403                 je L0x49d4
49D1:  268805               mov byte ptr es:[di], al
49D4:  47                   inc di
49D5:  4d                   dec bp
49D6:  feca                 dec dl
49D8:  80fa00               cmp dl, 0
49DB:  7506                 jne L0x49e3
49DD:  b25a                 mov dl, 0x5a
49DF:  81c7e600             add di, 0xe6
49E3:  83fd00               cmp bp, 0
49E6:  75b6                 jne L0x499e
49E8:  eb1b                 jmp L0x4a05
49EA:  268805               mov byte ptr es:[di], al
49ED:  47                   inc di
49EE:  4d                   dec bp
49EF:  feca                 dec dl
49F1:  80fa00               cmp dl, 0
49F4:  7506                 jne L0x49fc
49F6:  b25a                 mov dl, 0x5a
49F8:  81c7e600             add di, 0xe6
49FC:  83fd00               cmp bp, 0
49FF:  7404                 je L0x4a05
4A01:  e2e7                 loop L0x49ea
4A03:  eb99                 jmp L0x499e
4A05:  1f                   pop ds
4A06:  5b                   pop bx
4A07:  5a                   pop dx
4A08:  5d                   pop bp
4A09:  07                   pop es
4A0A:  5f                   pop di
4A0B:  59                   pop cx
4A0C:  58                   pop ax
4A0D:  cb                   retf 
