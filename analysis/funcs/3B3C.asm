FUNC 3B3C  size=137
3B3C:  50                   push ax
3B3D:  51                   push cx
3B3E:  57                   push di
3B3F:  06                   push es
3B40:  55                   push bp
3B41:  52                   push dx
3B42:  53                   push bx
3B43:  1e                   push ds
3B44:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3B47:  8ed8                 mov ds, ax
3B49:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3B4C:  8ec0                 mov es, ax
3B4E:  33c9                 xor cx, cx
3B50:  bdf401               mov bp, 0x1f4
3B53:  b232                 mov dl, 0x32
3B55:  8a840000             mov al, byte ptr [si]
3B59:  46                   inc si
3B5A:  3cfe                 cmp al, 0xfe
3B5C:  7526                 jne L0x3b84
3B5E:  8a8c0000             mov cl, byte ptr [si]
3B62:  46                   inc si
3B63:  8a840000             mov al, byte ptr [si]
3B67:  46                   inc si
3B68:  3cff                 cmp al, 0xff
3B6A:  7535                 jne L0x3ba1
3B6C:  47                   inc di
3B6D:  4d                   dec bp
3B6E:  feca                 dec dl
3B70:  80fa00               cmp dl, 0
3B73:  7506                 jne L0x3b7b
3B75:  b232                 mov dl, 0x32
3B77:  81c70e01             add di, 0x10e
3B7B:  83fd00               cmp bp, 0
3B7E:  743c                 je L0x3bbc
3B80:  e2ea                 loop L0x3b6c
3B82:  ebd1                 jmp L0x3b55
3B84:  3cff                 cmp al, 0xff
3B86:  7403                 je L0x3b8b
3B88:  268805               mov byte ptr es:[di], al
3B8B:  47                   inc di
3B8C:  4d                   dec bp
3B8D:  feca                 dec dl
3B8F:  80fa00               cmp dl, 0
3B92:  7506                 jne L0x3b9a
3B94:  b232                 mov dl, 0x32
3B96:  81c70e01             add di, 0x10e
3B9A:  83fd00               cmp bp, 0
3B9D:  75b6                 jne L0x3b55
3B9F:  eb1b                 jmp L0x3bbc
3BA1:  268805               mov byte ptr es:[di], al
3BA4:  47                   inc di
3BA5:  4d                   dec bp
3BA6:  feca                 dec dl
3BA8:  80fa00               cmp dl, 0
3BAB:  7506                 jne L0x3bb3
3BAD:  b232                 mov dl, 0x32
3BAF:  81c70e01             add di, 0x10e
3BB3:  83fd00               cmp bp, 0
3BB6:  7404                 je L0x3bbc
3BB8:  e2e7                 loop L0x3ba1
3BBA:  eb99                 jmp L0x3b55
3BBC:  1f                   pop ds
3BBD:  5b                   pop bx
3BBE:  5a                   pop dx
3BBF:  5d                   pop bp
3BC0:  07                   pop es
3BC1:  5f                   pop di
3BC2:  59                   pop cx
3BC3:  58                   pop ax
3BC4:  cb                   retf 
