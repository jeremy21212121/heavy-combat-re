FUNC 5B4D  size=137
5B4D:  50                   push ax
5B4E:  51                   push cx
5B4F:  57                   push di
5B50:  06                   push es
5B51:  55                   push bp
5B52:  52                   push dx
5B53:  53                   push bx
5B54:  1e                   push ds
5B55:  b86c1b               mov ax, 0x1b6c  ; RELOC (seg += load_seg)
5B58:  8ed8                 mov ds, ax
5B5A:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
5B5D:  8ec0                 mov es, ax
5B5F:  33c9                 xor cx, cx
5B61:  bd7206               mov bp, 0x672
5B64:  b232                 mov dl, 0x32
5B66:  8a840000             mov al, byte ptr [si]
5B6A:  46                   inc si
5B6B:  3cfe                 cmp al, 0xfe
5B6D:  7526                 jne L0x5b95
5B6F:  8a8c0000             mov cl, byte ptr [si]
5B73:  46                   inc si
5B74:  8a840000             mov al, byte ptr [si]
5B78:  46                   inc si
5B79:  3cff                 cmp al, 0xff
5B7B:  7535                 jne L0x5bb2
5B7D:  47                   inc di
5B7E:  4d                   dec bp
5B7F:  feca                 dec dl
5B81:  80fa00               cmp dl, 0
5B84:  7506                 jne L0x5b8c
5B86:  b232                 mov dl, 0x32
5B88:  81c70e01             add di, 0x10e
5B8C:  83fd00               cmp bp, 0
5B8F:  743c                 je L0x5bcd
5B91:  e2ea                 loop L0x5b7d
5B93:  ebd1                 jmp L0x5b66
5B95:  3cff                 cmp al, 0xff
5B97:  7403                 je L0x5b9c
5B99:  268805               mov byte ptr es:[di], al
5B9C:  47                   inc di
5B9D:  4d                   dec bp
5B9E:  feca                 dec dl
5BA0:  80fa00               cmp dl, 0
5BA3:  7506                 jne L0x5bab
5BA5:  b232                 mov dl, 0x32
5BA7:  81c70e01             add di, 0x10e
5BAB:  83fd00               cmp bp, 0
5BAE:  75b6                 jne L0x5b66
5BB0:  eb1b                 jmp L0x5bcd
5BB2:  268805               mov byte ptr es:[di], al
5BB5:  47                   inc di
5BB6:  4d                   dec bp
5BB7:  feca                 dec dl
5BB9:  80fa00               cmp dl, 0
5BBC:  7506                 jne L0x5bc4
5BBE:  b232                 mov dl, 0x32
5BC0:  81c70e01             add di, 0x10e
5BC4:  83fd00               cmp bp, 0
5BC7:  7404                 je L0x5bcd
5BC9:  e2e7                 loop L0x5bb2
5BCB:  eb99                 jmp L0x5b66
5BCD:  1f                   pop ds
5BCE:  5b                   pop bx
5BCF:  5a                   pop dx
5BD0:  5d                   pop bp
5BD1:  07                   pop es
5BD2:  5f                   pop di
5BD3:  59                   pop cx
5BD4:  58                   pop ax
5BD5:  cb                   retf 
