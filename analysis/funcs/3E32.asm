FUNC 3E32  size=182
3E32:  50                   push ax
3E33:  51                   push cx
3E34:  57                   push di
3E35:  06                   push es
3E36:  55                   push bp
3E37:  52                   push dx
3E38:  53                   push bx
3E39:  1e                   push ds
3E3A:  0fa0                 push fs
3E3C:  b8e22a               mov ax, 0x2ae2  ; RELOC (seg += load_seg)
3E3F:  8ed8                 mov ds, ax
3E41:  833ef0ad00           cmp word ptr [0xadf0], 0
3E46:  0f849300             je L0x3edd
3E4A:  bb0000               mov bx, 0
3E4D:  8e26f0ad             mov fs, word ptr [0xadf0]
3E51:  b86545               mov ax, 0x4565  ; RELOC (seg += load_seg)
3E54:  8ec0                 mov es, ax
3E56:  bf58e9               mov di, 0xe958
3E59:  03fb                 add di, bx
3E5B:  8b3678ad             mov si, word ptr [0xad78]
3E5F:  33c9                 xor cx, cx
3E61:  bd5802               mov bp, 0x258
3E64:  b232                 mov dl, 0x32
3E66:  8a840000             mov al, byte ptr [si]
3E6A:  46                   inc si
3E6B:  3cfe                 cmp al, 0xfe
3E6D:  7526                 jne L0x3e95
3E6F:  8a8c0000             mov cl, byte ptr [si]
3E73:  46                   inc si
3E74:  8a840000             mov al, byte ptr [si]
3E78:  46                   inc si
3E79:  3cff                 cmp al, 0xff
3E7B:  7535                 jne L0x3eb2
3E7D:  47                   inc di
3E7E:  4d                   dec bp
3E7F:  feca                 dec dl
3E81:  80fa00               cmp dl, 0
3E84:  7506                 jne L0x3e8c
3E86:  b232                 mov dl, 0x32
3E88:  81c70e01             add di, 0x10e
3E8C:  83fd00               cmp bp, 0
3E8F:  743c                 je L0x3ecd
3E91:  e2ea                 loop L0x3e7d
3E93:  ebd1                 jmp L0x3e66
3E95:  3cff                 cmp al, 0xff
3E97:  7403                 je L0x3e9c
3E99:  268805               mov byte ptr es:[di], al
3E9C:  47                   inc di
3E9D:  4d                   dec bp
3E9E:  feca                 dec dl
3EA0:  80fa00               cmp dl, 0
3EA3:  7506                 jne L0x3eab
3EA5:  b232                 mov dl, 0x32
3EA7:  81c70e01             add di, 0x10e
3EAB:  83fd00               cmp bp, 0
3EAE:  75b6                 jne L0x3e66
3EB0:  eb1b                 jmp L0x3ecd
3EB2:  268805               mov byte ptr es:[di], al
3EB5:  47                   inc di
3EB6:  4d                   dec bp
3EB7:  feca                 dec dl
3EB9:  80fa00               cmp dl, 0
3EBC:  7506                 jne L0x3ec4
3EBE:  b232                 mov dl, 0x32
3EC0:  81c70e01             add di, 0x10e
3EC4:  83fd00               cmp bp, 0
3EC7:  7404                 je L0x3ecd
3EC9:  e2e7                 loop L0x3eb2
3ECB:  eb99                 jmp L0x3e66
3ECD:  8ce0                 mov ax, fs
3ECF:  48                   dec ax
3ED0:  83f800               cmp ax, 0
3ED3:  7408                 je L0x3edd
3ED5:  8ee0                 mov fs, ax
3ED7:  83c30e               add bx, 0xe
3EDA:  e979ff               jmp L0x3e56
3EDD:  0fa1                 pop fs
3EDF:  1f                   pop ds
3EE0:  5b                   pop bx
3EE1:  5a                   pop dx
3EE2:  5d                   pop bp
3EE3:  07                   pop es
3EE4:  5f                   pop di
3EE5:  59                   pop cx
3EE6:  58                   pop ax
3EE7:  cb                   retf 
