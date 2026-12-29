FUNC 3993  size=144
3993:  50                   push ax
3994:  51                   push cx
3995:  57                   push di
3996:  06                   push es
3997:  55                   push bp
3998:  52                   push dx
3999:  53                   push bx
399A:  1e                   push ds
399B:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
399E:  8ed8                 mov ds, ax
39A0:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
39A3:  8ec0                 mov es, ax
39A5:  8b36a6ad             mov si, word ptr [0xada6]
39A9:  bfc35b               mov di, 0x5bc3
39AC:  33c9                 xor cx, cx
39AE:  bdbc07               mov bp, 0x7bc
39B1:  b23c                 mov dl, 0x3c
39B3:  8a840000             mov al, byte ptr [si]
39B7:  46                   inc si
39B8:  3cfe                 cmp al, 0xfe
39BA:  7526                 jne L0x39e2
39BC:  8a8c0000             mov cl, byte ptr [si]
39C0:  46                   inc si
39C1:  8a840000             mov al, byte ptr [si]
39C5:  46                   inc si
39C6:  3cff                 cmp al, 0xff
39C8:  7535                 jne L0x39ff
39CA:  47                   inc di
39CB:  4d                   dec bp
39CC:  feca                 dec dl
39CE:  80fa00               cmp dl, 0
39D1:  7506                 jne L0x39d9
39D3:  b23c                 mov dl, 0x3c
39D5:  81c70401             add di, 0x104
39D9:  83fd00               cmp bp, 0
39DC:  743c                 je L0x3a1a
39DE:  e2ea                 loop L0x39ca
39E0:  ebd1                 jmp L0x39b3
39E2:  3cff                 cmp al, 0xff
39E4:  7403                 je L0x39e9
39E6:  268805               mov byte ptr es:[di], al
39E9:  47                   inc di
39EA:  4d                   dec bp
39EB:  feca                 dec dl
39ED:  80fa00               cmp dl, 0
39F0:  7506                 jne L0x39f8
39F2:  b23c                 mov dl, 0x3c
39F4:  81c70401             add di, 0x104
39F8:  83fd00               cmp bp, 0
39FB:  75b6                 jne L0x39b3
39FD:  eb1b                 jmp L0x3a1a
39FF:  268805               mov byte ptr es:[di], al
3A02:  47                   inc di
3A03:  4d                   dec bp
3A04:  feca                 dec dl
3A06:  80fa00               cmp dl, 0
3A09:  7506                 jne L0x3a11
3A0B:  b23c                 mov dl, 0x3c
3A0D:  81c70401             add di, 0x104
3A11:  83fd00               cmp bp, 0
3A14:  7404                 je L0x3a1a
3A16:  e2e7                 loop L0x39ff
3A18:  eb99                 jmp L0x39b3
3A1A:  1f                   pop ds
3A1B:  5b                   pop bx
3A1C:  5a                   pop dx
3A1D:  5d                   pop bp
3A1E:  07                   pop es
3A1F:  5f                   pop di
3A20:  59                   pop cx
3A21:  58                   pop ax
3A22:  cb                   retf 
