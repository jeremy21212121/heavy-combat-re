FUNC 3A23  size=137
3A23:  50                   push ax
3A24:  51                   push cx
3A25:  57                   push di
3A26:  06                   push es
3A27:  55                   push bp
3A28:  52                   push dx
3A29:  53                   push bx
3A2A:  1e                   push ds
3A2B:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3A2E:  8ed8                 mov ds, ax
3A30:  b800a0               mov ax, 0xa000
3A33:  8ec0                 mov es, ax
3A35:  33c9                 xor cx, cx
3A37:  bdf401               mov bp, 0x1f4
3A3A:  b232                 mov dl, 0x32
3A3C:  8a840000             mov al, byte ptr [si]
3A40:  46                   inc si
3A41:  3cfe                 cmp al, 0xfe
3A43:  7526                 jne L0x3a6b
3A45:  8a8c0000             mov cl, byte ptr [si]
3A49:  46                   inc si
3A4A:  8a840000             mov al, byte ptr [si]
3A4E:  46                   inc si
3A4F:  3cff                 cmp al, 0xff
3A51:  7535                 jne L0x3a88
3A53:  47                   inc di
3A54:  4d                   dec bp
3A55:  feca                 dec dl
3A57:  80fa00               cmp dl, 0
3A5A:  7506                 jne L0x3a62
3A5C:  b232                 mov dl, 0x32
3A5E:  81c70e01             add di, 0x10e
3A62:  83fd00               cmp bp, 0
3A65:  743c                 je L0x3aa3
3A67:  e2ea                 loop L0x3a53
3A69:  ebd1                 jmp L0x3a3c
3A6B:  3cff                 cmp al, 0xff
3A6D:  7403                 je L0x3a72
3A6F:  268805               mov byte ptr es:[di], al
3A72:  47                   inc di
3A73:  4d                   dec bp
3A74:  feca                 dec dl
3A76:  80fa00               cmp dl, 0
3A79:  7506                 jne L0x3a81
3A7B:  b232                 mov dl, 0x32
3A7D:  81c70e01             add di, 0x10e
3A81:  83fd00               cmp bp, 0
3A84:  75b6                 jne L0x3a3c
3A86:  eb1b                 jmp L0x3aa3
3A88:  268805               mov byte ptr es:[di], al
3A8B:  47                   inc di
3A8C:  4d                   dec bp
3A8D:  feca                 dec dl
3A8F:  80fa00               cmp dl, 0
3A92:  7506                 jne L0x3a9a
3A94:  b232                 mov dl, 0x32
3A96:  81c70e01             add di, 0x10e
3A9A:  83fd00               cmp bp, 0
3A9D:  7404                 je L0x3aa3
3A9F:  e2e7                 loop L0x3a88
3AA1:  eb99                 jmp L0x3a3c
3AA3:  1f                   pop ds
3AA4:  5b                   pop bx
3AA5:  5a                   pop dx
3AA6:  5d                   pop bp
3AA7:  07                   pop es
3AA8:  5f                   pop di
3AA9:  59                   pop cx
3AAA:  58                   pop ax
3AAB:  cb                   retf 
